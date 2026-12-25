import 'package:flutter/foundation.dart';

import '../core/api_client.dart';
import '../core/api_exception.dart';

class SystemRepository {
  const SystemRepository(this._api);
  final ApiClient _api;

  Future<bool> isHealthy() async {
    final json = await _api.get('/api/health', authenticated: false);
    return json['ok'] == true;
  }

  /// Checks `/api/health` and prints the backend connection status to the console.
  Future<bool> checkConnection() async {
    debugPrint(
      '[Connection] Checking backend at ${_api.baseUrl}/api/health ...',
    );
    try {
      final ok = await isHealthy();
      if (ok) {
        debugPrint('[Connection] Backend CONNECTED (${_api.baseUrl})');
      } else {
        debugPrint(
          '[Connection] Backend responded, but health check failed (${_api.baseUrl})',
        );
      }
      return ok;
    } on ApiException catch (e) {
      debugPrint(
        '[Connection] Backend NOT CONNECTED (${_api.baseUrl}): ${e.message}',
      );
      return false;
    } catch (e) {
      debugPrint('[Connection] Backend NOT CONNECTED (${_api.baseUrl}): $e');
      return false;
    }
  }
}
