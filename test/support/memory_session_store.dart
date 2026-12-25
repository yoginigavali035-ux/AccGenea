import 'package:genealogy_application/core/session_store.dart';

class MemorySessionStore implements SessionStore {
  MemorySessionStore([this.token]);

  String? token;

  @override
  Future<String?> read() async => token;

  @override
  Future<void> write(String token) async => this.token = token;

  @override
  Future<void> clear() async => token = null;
}
