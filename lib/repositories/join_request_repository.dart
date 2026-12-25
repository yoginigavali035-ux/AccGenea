import '../core/api_client.dart';
import '../core/json.dart';
import '../models/enums.dart';
import '../models/join_request.dart';

class JoinRequestRepository {
  const JoinRequestRepository(this._api);
  final ApiClient _api;

  /// "This record is me."
  Future<CreatedJoinRequest> createForPerson(String personId) =>
      _create({'personId': personId});

  /// Join a tree found through the village search.
  Future<CreatedJoinRequest> createForTree({
    required String treeId,
    required String name,
    Gender gender = Gender.unspecified,
    DateTime? dateOfBirth,
    String? birthplace,
  }) => _create({
    'treeId': treeId,
    'requesterName': name.trim(),
    'requesterGender': gender.value,
    'requesterDob': ?formatDateOnly(dateOfBirth),
    'requesterBirthplace': ?blankToNull(birthplace),
  });

  Future<CreatedJoinRequest> _create(Json body) async =>
      CreatedJoinRequest.fromJson(
        await _api.post('/api/join-requests', body: body),
      );

  Future<List<JoinRequestItem>> listPending() async {
    final json = await _api.get('/api/join-requests');
    return parseList(json['requests'], JoinRequestItem.fromJson);
  }

  Future<void> approve(String id) =>
      _api.post('/api/join-requests/$id/approve');

  Future<void> reject(String id) => _api.post('/api/join-requests/$id/reject');
}
