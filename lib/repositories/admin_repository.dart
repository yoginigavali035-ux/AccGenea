import '../core/api_client.dart';
import '../core/json.dart';
import '../models/admin_models.dart';

class AdminRepository {
  const AdminRepository(this._api);

  final ApiClient _api;

  Future<List<AdminHierarchy>> listHierarchies() async {
    final json = await _api.get('/api/admin/hierarchies');
    return parseList(json['hierarchies'], AdminHierarchy.fromJson);
  }

  Future<AdminHierarchyGraph> getHierarchyGraph(String hierarchyId) async {
    final json = await _api.get('/api/admin/hierarchies/$hierarchyId/graph');
    return AdminHierarchyGraph.fromJson(json);
  }

  Future<int> setHierarchyBlocked(String hierarchyId, bool blocked) async {
    final json = await _api.post(
      '/api/admin/hierarchies/$hierarchyId/block',
      body: {'blocked': blocked},
    );
    return (json['affectedUsers'] as num?)?.toInt() ?? 0;
  }

  Future<List<AdminUser>> listUsers() async {
    final json = await _api.get('/api/admin/users');
    return parseList(json['users'], AdminUser.fromJson);
  }

  Future<void> setUserBlocked(String userId, bool blocked) async {
    await _api.post(
      '/api/admin/users/$userId/block',
      body: {'blocked': blocked},
    );
  }

  Future<AdminPasswordCheckResult> checkUserPassword(
    String userId,
    String password,
  ) async {
    final json = await _api.post(
      '/api/admin/users/$userId/check-password',
      body: {'password': password},
    );
    return AdminPasswordCheckResult.fromJson(json);
  }

  Future<String> setUserPassword(String userId, String newPassword) async {
    final json = await _api.post(
      '/api/admin/users/$userId/set-password',
      body: {'newPassword': newPassword},
    );
    return json['message'] as String? ?? 'Password updated.';
  }
}
