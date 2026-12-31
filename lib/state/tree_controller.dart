import 'package:flutter/foundation.dart';

import '../core/api_exception.dart';
import '../core/photo_cache.dart';
import '../models/enums.dart';
import '../models/family_tree.dart';
import '../models/join_request.dart';
import '../models/person.dart';
import '../repositories/join_request_repository.dart';
import '../repositories/people_repository.dart';
import '../repositories/tree_repository.dart';

/// The signed-in user's tree. After every change the tree is reloaded, since
/// the server recalculates generations, relations and links.
///
/// Changes throw [ApiException] when they fail; a failed reload is reported
/// through [error] instead.
class TreeController extends ChangeNotifier {
  TreeController(this._tree, this._people, this._joinRequests);

  final TreeRepository _tree;
  final PeopleRepository _people;
  final JoinRequestRepository _joinRequests;

  FamilyTree? tree;
  List<JoinRequestItem> joinRequests = const [];
  bool loading = false;
  String? error;
  String? joinRequestsError;

  /// True when the server says the user is no longer an approved member.
  bool membershipLost = false;

  Map<String, Person> _byId = const {};
  int _session = 0;
  int _loadId = 0;

  List<Person> get people => tree?.people ?? const [];
  Person? person(String id) => _byId[id];

  List<Person> childrenOf(String id) => [
    for (final p in people)
      if (p.parents.any((link) => link.personId == id)) p,
  ];

  List<Person> siblingsOf(Person person) {
    final parentIds = {for (final link in person.parents) link.personId};
    return [
      for (final p in people)
        if (p.id != person.id &&
            p.parents.any((link) => parentIds.contains(link.personId)))
          p,
    ];
  }

  /// Drops everything that belongs to the previous session.
  void clear() {
    _session++;
    _loadId++;
    tree = null;
    _byId = const {};
    joinRequests = const [];
    loading = false;
    error = joinRequestsError = null;
    membershipLost = false;
    notifyListeners();
  }

  Future<void> load() async {
    final id = ++_loadId;
    loading = true;
    error = null;
    notifyListeners();
    await Future.wait([_loadTree(id), _loadJoinRequests(id)]);
    if (id != _loadId) return;
    loading = false;
    notifyListeners();
  }

  Future<void> _loadTree(int id) async {
    try {
      final result = await _tree.getTree();
      if (id != _loadId) return;
      _setTree(result);
    } on ApiException catch (e) {
      if (id != _loadId) return;
      error = e.message;
      membershipLost = e.isForbidden;
    }
  }

  Future<void> _loadJoinRequests(int id) async {
    try {
      final result = await _joinRequests.listPending();
      if (id != _loadId) return;
      joinRequests = result;
      joinRequestsError = null;
    } on ApiException catch (e) {
      if (id != _loadId) return;
      joinRequestsError = e.message;
    }
  }

  void _setTree(FamilyTree value) {
    tree = value;
    _byId = {for (final p in value.people) p.id: p};
  }

  /// Fetches the latest version of one person.
  Future<void> refreshPerson(String id) async {
    final session = _session;
    final loadId = _loadId;
    final fresh = await _people.get(id);
    final current = tree;
    final known = _byId[id];
    // A full reload started meanwhile is at least as recent.
    if (session != _session || loadId != _loadId) return;
    if (current == null || known == null) return;
    _setTree(
      FamilyTree(
        treeId: current.treeId,
        rootPersonId: current.rootPersonId,
        details: current.details,
        people: [
          for (final p in current.people)
            p.id == id ? fresh.withTreeFieldsOf(known) : p,
        ],
      ),
    );
    notifyListeners();
  }

  Future<Person> addRelative({
    required String targetPersonId,
    required RelativeRelation relation,
    required ParentType parentType,
    required PersonInput person,
  }) async {
    final session = _session;
    final res = await _people.addRelative(
      targetPersonId: targetPersonId,
      relation: relation,
      parentType: parentType,
      person: person,
    );
    if (session == _session) await load();
    return res.person;
  }

  Future<Person> linkRelative({
    required String targetPersonId,
    required RelativeRelation relation,
    required ParentType parentType,
    required String existingPersonId,
  }) async {
    final session = _session;
    final res = await _people.linkRelative(
      targetPersonId: targetPersonId,
      relation: relation,
      parentType: parentType,
      existingPersonId: existingPersonId,
    );
    if (session == _session) await load();
    return res.person;
  }

  Future<Person> uploadPhoto(
    String id,
    Uint8List bytes, {
    String filename = 'photo.jpg',
    String contentType = 'image/jpeg',
    PhotoCache? cache,
  }) async {
    final session = _session;
    final previousUrl = person(id)?.photoUrl;
    final updated = await _people.uploadPhoto(
      id,
      bytes,
      filename: filename,
      contentType: contentType,
    );
    if (previousUrl != null && previousUrl != updated.photoUrl) {
      cache?.evictUrl(previousUrl);
    }
    if (updated.photoUrl.isNotEmpty) {
      cache?.put(updated.photoUrl, bytes);
    }
    if (session == _session) await load();
    return updated;
  }

  Future<Person> deletePhoto(String id, {PhotoCache? cache}) async {
    final session = _session;
    final previousUrl = person(id)?.photoUrl;
    final updated = await _people.deletePhoto(id);
    cache?.evictUrl(previousUrl);
    cache?.evictPerson(id);
    if (session == _session) await load();
    return updated;
  }

  Future<Person> updatePerson(String id, PersonInput person) async {
    final session = _session;
    final updated = await _people.update(id, person);
    if (session == _session) await load();
    return updated;
  }

  Future<void> deletePerson(String id, {PhotoCache? cache}) async {
    await _change(() => _people.delete(id));
    cache?.evictPerson(id);
  }

  Future<void> updateDetails(TreeDetailsInput input) =>
      _change(() => _tree.updateDetails(input));

  Future<void> approve(String requestId) =>
      _change(() => _joinRequests.approve(requestId));

  Future<void> reject(String requestId) =>
      _change(() => _joinRequests.reject(requestId));

  Future<void> _change(Future<Object?> Function() action) async {
    final session = _session;
    await action();
    if (session == _session) await load();
  }
}
