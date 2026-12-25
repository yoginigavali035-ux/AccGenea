import 'dart:typed_data';

import '../core/api_client.dart';
import '../core/json.dart';
import '../models/enums.dart';
import '../models/family_tree.dart';
import '../models/matches.dart';
import '../models/person.dart';

class PeopleRepository {
  const PeopleRepository(this._api);
  final ApiClient _api;

  /// The backend only matches when a date of birth or father's name is given.
  Future<List<OnboardingMatch>> match({
    required String name,
    DateTime? dateOfBirth,
    String? fatherName,
  }) async {
    final json = await _api.post(
      '/api/people/match',
      body: {
        'name': name.trim(),
        'dateOfBirth': ?formatDateOnly(dateOfBirth),
        'fatherName': ?blankToNull(fatherName),
      },
    );
    return parseList(json['matches'], OnboardingMatch.fromJson);
  }

  /// Creates a new tree with the signed-in user as its first person.
  Future<SelfProfile> createSelf(
    PersonInput person,
    TreeDetailsInput origin,
  ) async {
    final json = await _api.post(
      '/api/people/self',
      // The person's name goes last: the tree is named after it.
      body: {...origin.toJson(), ...person.toJson()},
    );
    return SelfProfile.fromJson(json);
  }

  Future<List<Person>> list() async {
    final json = await _api.get('/api/people');
    return parseList(json['people'], Person.fromJson);
  }

  Future<Person> get(String id) async {
    final json = await _api.get('/api/people/$id');
    return Person.fromJson(json['person'] as Json);
  }

  Future<List<DuplicateMatch>> duplicates(String name) async {
    final json = await _api.get(
      '/api/people/duplicates',
      query: {'name': name},
    );
    return parseList(json['matches'], DuplicateMatch.fromJson);
  }

  Future<AddRelativeResult> addRelative({
    required String targetPersonId,
    required RelativeRelation relation,
    required PersonInput person,
    ParentType parentType = ParentType.biological,
  }) => _addRelative(targetPersonId, relation, parentType, person.toJson());

  Future<AddRelativeResult> linkRelative({
    required String targetPersonId,
    required RelativeRelation relation,
    required String existingPersonId,
    ParentType parentType = ParentType.biological,
  }) => _addRelative(targetPersonId, relation, parentType, {
    'existingPersonId': existingPersonId,
  });

  Future<AddRelativeResult> _addRelative(
    String targetPersonId,
    RelativeRelation relation,
    ParentType parentType,
    Json fields,
  ) async {
    final json = await _api.post(
      '/api/people/relative',
      body: {
        'targetPersonId': targetPersonId,
        'relation': relation.name,
        if (relation.usesParentType) 'parentType': parentType.name,
        ...fields,
      },
    );
    return AddRelativeResult.fromJson(json);
  }

  Future<Person> update(String id, PersonInput person) async {
    final json = await _api.patch('/api/people/$id', body: person.toJson());
    return Person.fromJson(json['person'] as Json);
  }

  Future<void> delete(String id) => _api.delete('/api/people/$id');

  Future<Person> uploadPhoto(
    String id,
    Uint8List bytes, {
    String filename = 'photo.jpg',
    String contentType = 'image/jpeg',
  }) async {
    final json = await _api.postMultipart(
      '/api/people/$id/photo',
      fieldName: 'photo',
      bytes: bytes,
      filename: filename,
      contentType: contentType,
    );
    return Person.fromJson(json['person'] as Json);
  }

  Future<Person> deletePhoto(String id) async {
    final json = await _api.delete('/api/people/$id/photo');
    return Person.fromJson(json['person'] as Json);
  }
}
