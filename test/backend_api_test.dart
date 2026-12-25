@Timeout(Duration(minutes: 1))
library;

import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_application/core/api_client.dart';
import 'package:genealogy_application/core/api_exception.dart';
import 'package:genealogy_application/core/json.dart';
import 'package:genealogy_application/models/enums.dart';
import 'package:genealogy_application/models/family_tree.dart';
import 'package:genealogy_application/models/person.dart';
import 'package:genealogy_application/repositories/auth_repository.dart';
import 'package:genealogy_application/repositories/join_request_repository.dart';
import 'package:genealogy_application/repositories/people_repository.dart';
import 'package:genealogy_application/repositories/system_repository.dart';
import 'package:genealogy_application/repositories/tree_repository.dart';

import 'support/memory_session_store.dart';

/// Every endpoint against the real backend code. Creates accounts, so point it
/// at `tool/test_backend.js`, never at the real database:
///
/// flutter test --dart-define=TEST_API_URL=http://localhost:5055
const testApiUrl = String.fromEnvironment('TEST_API_URL');

class Session {
  Session([MemorySessionStore? store]) : store = store ?? MemorySessionStore() {
    api = ApiClient(sessionStore: this.store, baseUrl: testApiUrl);
  }

  final MemorySessionStore store;
  late final ApiClient api;
  late final system = SystemRepository(api);
  late final auth = AuthRepository(api);
  late final people = PeopleRepository(api);
  late final tree = TreeRepository(api);
  late final requests = JoinRequestRepository(api);
}

Matcher failsWith(int status, [String? message]) {
  var matcher = isA<ApiException>().having((e) => e.statusCode, 'code', status);
  if (message != null) {
    matcher = matcher.having((e) => e.message, 'message', contains(message));
  }
  return throwsA(matcher);
}

void main() {
  final run = DateTime.now().microsecondsSinceEpoch;
  String email(String name) => '$name.$run@example.com';
  const password = 'secret-123';

  group(
    'backend',
    skip: testApiUrl.isEmpty ? 'TEST_API_URL not set' : null,
    () {
      test('health and public location catalogue', () async {
        final s = Session();
        expect(await s.system.isHealthy(), isTrue);
        final locations = await s.tree.locations();
        expect(locations['Nashik']!['Sinnar'], contains('Musalgaon'));
      });

      test('authentication', () async {
        final s = Session();
        await expectLater(s.auth.me(), failsWith(401));
        await expectLater(s.auth.register('bad', password), failsWith(400));
        await expectLater(
          s.auth.register(email('auth'), '123'),
          failsWith(400),
        );

        final user = await s.auth.register(' ${email('auth')} ', password);
        expect(user.email, email('auth'));
        expect(user.membershipStatus, MembershipStatus.none);
        expect(user.treeId, isNull);
        expect(s.store.token, isNotEmpty);
        expect((await s.auth.me()).id, user.id);

        await expectLater(
          Session().auth.register(email('auth'), password),
          failsWith(409),
        );
        await expectLater(
          Session().auth.login(email('auth'), 'wrong-password'),
          failsWith(401, 'Invalid email or password'),
        );
        final other = Session();
        expect((await other.auth.login(email('auth'), password)).id, user.id);

        // The saved token resumes the session after an app restart.
        final restarted = Session(MemorySessionStore(s.store.token));
        expect(await restarted.api.restoreSession(), isTrue);
        expect((await restarted.auth.me()).id, user.id);

        await s.auth.logout();
        await s.api.clearSession();
        await expectLater(s.auth.me(), failsWith(401));

        final forged = Session(MemorySessionStore('not.a.token'));
        await forged.api.restoreSession();
        await expectLater(forged.auth.me(), failsWith(401));
      });

      test('members only', () async {
        final s = Session();
        await s.auth.register(email('outsider'), password);
        await expectLater(s.tree.getTree(), failsWith(403));
        await expectLater(s.people.list(), failsWith(403));
        await expectLater(s.requests.listPending(), failsWith(403));
        await expectLater(
          s.tree.updateDetails(const TreeDetailsInput(name: 'x')),
          failsWith(403),
        );
      });

      test('tree and people CRUD', () async {
        final s = Session();
        await s.auth.register(email('crud'), password);
        final self = await s.people.createSelf(
          PersonInput(
            name: 'Aarav Sharma',
            gender: Gender.male,
            dateOfBirth: DateTime(1995, 5, 10),
            birthplace: 'Pune',
          ),
          const TreeDetailsInput(kul: 'Sharma', gotra: 'Bharadwaj'),
        );
        final rootId = self.rootPersonId;
        expect(self.person.id, rootId);
        expect(formatDateOnly(self.person.dateOfBirth), '1995-05-10');
        final me = await s.auth.me();
        expect(me.hasTree, isTrue);
        expect(me.treeId, self.treeId);
        await expectLater(
          s.people.createSelf(
            const PersonInput(name: 'Again'),
            const TreeDetailsInput(),
          ),
          failsWith(409),
        );

        // A sibling needs a parent first.
        await expectLater(
          s.people.addRelative(
            targetPersonId: rootId,
            relation: RelativeRelation.brother,
            person: const PersonInput(name: 'Rohan'),
          ),
          failsWith(400, 'Add at least one parent'),
        );

        Future<Person> add(
          RelativeRelation relation,
          PersonInput person, {
          String? to,
          ParentType type = ParentType.biological,
        }) async {
          final result = await s.people.addRelative(
            targetPersonId: to ?? rootId,
            relation: relation,
            person: person,
            parentType: type,
          );
          expect(result.createdNew, isTrue);
          expect(result.target.id, to ?? rootId);
          return result.person;
        }

        final father = await add(
          RelativeRelation.father,
          PersonInput(
            name: 'Rajesh  Sharma',
            dateOfBirth: DateTime(1966, 11, 5),
            marriageDate: DateTime(1990, 2, 1),
            deathDate: DateTime(2020, 12, 31),
            birthplace: 'Jaipur',
            currentPlace: 'Pune',
            notes: 'Line one\nपरिवार',
            maidenName: 'n/a',
            parentsVillage: 'Sanganer',
          ),
        );
        expect(father.name, 'Rajesh Sharma');
        expect(father.gender, Gender.male);
        expect(father.notes, 'Line one\nपरिवार');
        expect(formatDateOnly(father.deathDate), '2020-12-31');
        final mother = await add(
          RelativeRelation.mother,
          const PersonInput(name: 'Priya Iyer'),
        );
        final sister = await add(
          RelativeRelation.sister,
          const PersonInput(name: 'Kavya Sharma'),
        );
        expect(sister.parents.map((p) => p.personId), {father.id, mother.id});
        final spouse = await add(
          RelativeRelation.spouse,
          const PersonInput(name: 'Meera Nair', gender: Gender.female),
        );
        final child = await add(
          RelativeRelation.child,
          const PersonInput(name: 'Diya Sharma', gender: Gender.female),
          type: ParentType.adoptive,
        );
        expect(child.parents.single.type, ParentType.adoptive);

        await expectLater(
          s.people.addRelative(
            targetPersonId: rootId,
            relation: RelativeRelation.father,
            person: const PersonInput(name: 'Third Parent'),
          ),
          failsWith(400, 'at most two biological parents'),
        );

        // Link two people who are both already in the tree.
        final linked = await s.people.linkRelative(
          targetPersonId: father.id,
          relation: RelativeRelation.spouse,
          existingPersonId: mother.id,
        );
        expect(linked.createdNew, isFalse);
        expect(linked.person.spouses, [father.id]);

        final duplicates = await s.people.duplicates('  AARAV   sharma ');
        expect(duplicates.single.id, rootId);
        expect(duplicates.single.parents.map((p) => p.name), {
          'Rajesh Sharma',
          'Priya Iyer',
        });
        expect(duplicates.single.spouses.single.id, spouse.id);
        expect(await s.people.duplicates('Nobody'), isEmpty);

        final tree = await s.tree.getTree();
        final byId = {for (final p in tree.people) p.id: p};
        expect(tree.rootPersonId, rootId);
        expect(tree.details!.gotra, 'Bharadwaj');
        expect(byId.keys, {
          rootId,
          father.id,
          mother.id,
          sister.id,
          spouse.id,
          child.id,
        });
        expect(byId[rootId]!.isSelf, isTrue);
        expect(byId[rootId]!.canDelete, isFalse);
        expect(byId[father.id]!.generation, 1);
        expect(byId[father.id]!.level, 1);
        expect(byId[father.id]!.relationToUser, 'father');
        expect(byId[child.id]!.generation, 3);
        expect(byId[spouse.id]!.relationToUser, 'wife');
        expect((await s.people.list()).length, 6);

        // PATCH updates contactNumber/currentAddress and clears emptied fields.
        final withContact = await s.people.update(
          father.id,
          const PersonInput(
            name: 'Rajesh K Sharma',
            gender: Gender.male,
            contactNumber: '+91 98765 43210',
            currentAddress: 'A-102, Sai Residency, Nashik',
          ),
        );
        expect(withContact.contactNumber, '+91 98765 43210');
        expect(withContact.currentAddress, 'A-102, Sai Residency, Nashik');
        final edited = await s.people.update(
          father.id,
          const PersonInput(name: 'Rajesh K Sharma', gender: Gender.male),
        );
        expect(edited.dateOfBirth, isNull);
        expect(edited.birthplace, isEmpty);
        expect(edited.contactNumber, isEmpty);
        expect(edited.currentAddress, isEmpty);

        // Upload, fetch, replace, and delete a member profile photo.
        final pngBytes = Uint8List.fromList([
          0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D,
          0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
          0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00,
          0x0A, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
          0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49,
          0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
        ]);
        final withPhoto = await s.people.uploadPhoto(
          father.id,
          pngBytes,
          filename: 'father.png',
        );
        expect(withPhoto.photoUrl, startsWith('/api/people/${father.id}/photo'));
        final fetchedPhoto = await s.api.getBytes(withPhoto.photoUrl);
        expect(fetchedPhoto, pngBytes);
        final withoutPhoto = await s.people.deletePhoto(father.id);
        expect(withoutPhoto.photoUrl, isEmpty);
        final reread = await s.people.get(father.id);
        expect(reread.name, 'Rajesh K Sharma');
        expect(reread.notes, isEmpty);
        expect(reread.updatedAt!.isAfter(reread.createdAt!), isTrue);
        await expectLater(
          s.people.update(father.id, const PersonInput(name: ' ')),
          failsWith(400),
        );

        await expectLater(s.people.delete(rootId), failsWith(400));
        await s.people.delete(child.id);
        await expectLater(s.people.get(child.id), failsWith(404));
        await expectLater(s.people.get('nonsense'), failsWith(400));

        final details = await s.tree.updateDetails(
          const TreeDetailsInput(
            name: 'Sharma Vanshavali',
            kul: 'Sharma',
            gotra: 'Kashyap',
            district: 'Nashik',
            taluka: 'Yeola',
            nativeVillage: 'Patoda',
          ),
        );
        expect(details.location, 'Patoda, Yeola, Nashik');
        expect((await s.tree.getTree()).details!.gotra, 'Kashyap');
      });

      test('member photos', () async {
        final s = Session();
        await s.auth.register(email('photo'), password);
        final self = await s.people.createSelf(
          const PersonInput(name: 'Photo Owner'),
          const TreeDetailsInput(),
        );
        final id = self.rootPersonId;
        expect(self.person.hasPhoto, isFalse);
        await expectLater(
          s.api.getBytes('/api/people/$id/photo'),
          failsWith(404),
        );

        // The backend looks at the first bytes only.
        final jpeg = Uint8List.fromList([0xFF, 0xD8, 0xFF, ...List.filled(64, 7)]);
        final uploaded = await s.people.uploadPhoto(id, jpeg);
        expect(uploaded.photoUrl, startsWith('/api/people/$id/photo?v='));
        expect(await s.api.getBytes(uploaded.photoUrl), jpeg);
        final inTree = (await s.tree.getTree()).people.single;
        expect(inTree.photoUrl, uploaded.photoUrl);

        await expectLater(
          s.people.uploadPhoto(id, Uint8List.fromList(List.filled(64, 1))),
          failsWith(400, 'Only JPEG, PNG, and WebP'),
        );
        final stranger = Session();
        await stranger.auth.register(email('stranger'), password);
        await expectLater(
          stranger.api.getBytes(uploaded.photoUrl),
          failsWith(403),
        );

        expect((await s.people.deletePhoto(id)).hasPhoto, isFalse);
        await expectLater(s.api.getBytes(uploaded.photoUrl), failsWith(404));
      });

      test('village search, matching and join requests', () async {
        final owner = Session();
        final kul = 'Kul$run';
        await owner.auth.register(email('owner'), password);
        final self = await owner.people.createSelf(
          const PersonInput(name: 'Owner Patil', gender: Gender.male),
          TreeDetailsInput(
            kul: kul,
            district: 'Nashik',
            taluka: 'Sinnar',
            nativeVillage: 'Wavi',
          ),
        );
        final son = await owner.people.addRelative(
          targetPersonId: self.rootPersonId,
          relation: RelativeRelation.child,
          person: PersonInput(
            name: 'Son $run',
            gender: Gender.male,
            dateOfBirth: DateTime(2001, 1, 31),
          ),
        );

        // Claim an existing record.
        final claimer = Session();
        await claimer.auth.register(email('claimer'), password);
        expect(await claimer.people.match(name: 'Son $run'), isEmpty);
        final match = (await claimer.people.match(
          name: 'son $run',
          dateOfBirth: DateTime(2001, 1, 31),
        )).single;
        expect(match.personId, son.person.id);
        expect(match.fatherName, 'Owner Patil');
        expect(match.taluka, 'Sinnar');
        expect(
          await claimer.people.match(
            name: 'Son $run',
            fatherName: 'owner patil',
          ),
          hasLength(1),
        );
        final created = await claimer.requests.createForPerson(match.personId);
        expect(created.status, 'pending');
        expect(created.membershipStatus, MembershipStatus.pending);
        final repeated = await claimer.requests.createForPerson(match.personId);
        expect(repeated.id, created.id);
        expect(
          (await claimer.auth.me()).membershipStatus,
          MembershipStatus.pending,
        );

        // Join a tree found by village.
        final joiner = Session();
        await joiner.auth.register(email('joiner'), password);
        final exact = await joiner.tree.search(
          district: 'Nashik',
          taluka: 'Sinnar',
          village: 'wavi',
          kul: kul,
        );
        expect(exact.matches.single.treeId, self.treeId);
        expect(exact.matches.single.generationCount, 2);
        final nearby = await joiner.tree.search(
          district: 'Nashik',
          taluka: 'Sinnar',
          village: 'Gonde',
          kul: kul,
        );
        expect(nearby.matches, isEmpty);
        expect(nearby.nearbyMatches.single.nativeVillage, 'Wavi');
        await joiner.requests.createForTree(
          treeId: self.treeId,
          name: 'Joiner',
          gender: Gender.female,
          dateOfBirth: DateTime(1999, 9, 9),
          birthplace: 'Nashik',
        );

        final pending = await owner.requests.listPending();
        expect(pending, hasLength(2));
        final claim = pending.firstWhere((r) => !r.isTreeJoin);
        final join = pending.firstWhere((r) => r.isTreeJoin);
        expect(claim.requesterEmail, email('claimer'));
        expect(claim.personId, son.person.id);
        expect(join.personName, 'Joiner');
        expect(join.createdAt, isNotNull);

        await owner.requests.reject(join.id);
        expect(
          (await joiner.auth.me()).membershipStatus,
          MembershipStatus.none,
        );
        await expectLater(owner.requests.approve(join.id), failsWith(404));

        await owner.requests.approve(claim.id);
        expect(await owner.requests.listPending(), isEmpty);
        final approved = await claimer.auth.me();
        expect(approved.hasTree, isTrue);
        expect(approved.rootPersonId, son.person.id);

        // Shared tree, individual permissions.
        final claimed = await claimer.people.get(son.person.id);
        expect(claimed.isClaimed, isTrue);
        expect(claimed.canEdit, isTrue);
        final ownersRecord = await claimer.people.get(self.rootPersonId);
        expect(ownersRecord.canEdit, isFalse);
        await expectLater(
          claimer.people.update(
            self.rootPersonId,
            const PersonInput(name: 'Nope'),
          ),
          failsWith(403),
        );
        await expectLater(owner.people.delete(son.person.id), failsWith(403));

        // Second try, approved: the joiner gets an unlinked record.
        await joiner.requests.createForTree(
          treeId: self.treeId,
          name: 'Joiner',
        );
        await owner.requests.approve(
          (await owner.requests.listPending()).single.id,
        );
        final joined = (await owner.tree.getTree()).people.firstWhere(
          (p) => p.name == 'Joiner',
        );
        expect(joined.generation, isNull);
        expect(joined.relationToUser, 'relative');
      });
    },
  );
}
