import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_application/core/api_client.dart';
import 'package:genealogy_application/core/api_exception.dart';
import 'package:genealogy_application/repositories/system_repository.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'support/memory_session_store.dart';

void main() {
  late MemorySessionStore store;
  late List<http.Request> requests;

  ApiClient client(http.Response Function(http.Request) respond) => ApiClient(
    sessionStore: store,
    baseUrl: 'http://test',
    httpClient: MockClient((request) async {
      requests.add(request);
      return respond(request);
    }),
  );

  setUp(() {
    store = MemorySessionStore();
    requests = [];
  });

  test('saves the session cookie and sends it with later requests', () async {
    final api = client(
      (_) => http.Response(
        '{}',
        200,
        headers: {
          'set-cookie':
              'token=abc.def.ghi; Max-Age=604800; Path=/; '
              'Expires=Wed, 30 Dec 2026 10:00:00 GMT; HttpOnly; SameSite=Lax',
        },
      ),
    );
    await api.post('/api/auth/login', body: {}, authenticated: false);
    await api.get('/api/auth/me');

    expect(store.token, 'abc.def.ghi');
    expect(requests.first.headers.containsKey('Cookie'), isFalse);
    expect(requests.last.headers['Cookie'], 'token=abc.def.ghi');
  });

  test('restores and clears the saved session', () async {
    store.token = 'saved';
    final api = client((_) => http.Response('{}', 200));
    expect(await api.restoreSession(), isTrue);
    await api.get('/x');
    await api.clearSession();
    await api.get('/x');

    expect(requests.first.headers['Cookie'], 'token=saved');
    expect(requests.last.headers.containsKey('Cookie'), isFalse);
    expect(store.token, isNull);
  });

  test('reports the server message and an expired session', () async {
    var expired = 0;
    final api = client(
      (_) => http.Response(jsonEncode({'message': 'Invalid session.'}), 401),
    )..onUnauthorized = () => expired++;

    final error = isA<ApiException>()
        .having((e) => e.message, 'message', 'Invalid session.')
        .having((e) => e.statusCode, 'statusCode', 401);
    await expectLater(api.get('/x'), throwsA(error));
    expect(expired, 1);

    // A wrong password is not an expired session.
    await expectLater(
      api.post('/api/auth/login', body: {}, authenticated: false),
      throwsA(error),
    );
    expect(expired, 1);
  });

  test('turns network and non-JSON failures into ApiException', () async {
    final offline = ApiClient(
      sessionStore: store,
      baseUrl: 'http://test',
      httpClient: MockClient((_) => throw http.ClientException('refused')),
    );
    await expectLater(offline.get('/x'), throwsA(isA<ApiException>()));

    final html = client((_) => http.Response('<html></html>', 502));
    await expectLater(
      html.get('/x'),
      throwsA(isA<ApiException>().having((e) => e.statusCode, 'status', 502)),
    );
  });

  test('tells connection failures and server errors apart', () async {
    Future<String> messageOf(ApiClient api) async {
      try {
        await api.get('/x');
      } on ApiException catch (e) {
        return e.message;
      }
      fail('Expected an ApiException');
    }

    // A real closed port, through the real HTTP client.
    final socket = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    final port = socket.port;
    await socket.close();
    final closed = ApiClient(
      sessionStore: store,
      baseUrl: 'http://127.0.0.1:$port',
    );
    expect(await messageOf(closed), contains('is not running'));

    final unknown = ApiClient(
      sessionStore: store,
      baseUrl: 'http://no-such-host.invalid',
    );
    expect(await messageOf(unknown), contains('could not be found'));

    ApiClient failing(Exception error) => ApiClient(
      sessionStore: store,
      baseUrl: 'http://test',
      httpClient: MockClient((_) => throw error),
    );
    expect(
      await messageOf(
        failing(const SocketException('', osError: OSError('', 101))),
      ),
      contains('No network connection'),
    );
    expect(
      await messageOf(
        failing(const SocketException('', osError: OSError('', 113))),
      ),
      contains('same Wi-Fi'),
    );
    expect(
      await messageOf(failing(const HandshakeException('bad certificate'))),
      contains('secure connection'),
    );

    final slow = ApiClient(
      sessionStore: store,
      baseUrl: 'http://test',
      timeout: const Duration(milliseconds: 20),
      httpClient: MockClient((_) => Completer<http.Response>().future),
    );
    expect(await messageOf(slow), contains('did not respond in time'));

    expect(
      await messageOf(client((_) => http.Response('{"message":"x"}', 500))),
      contains('HTTP 500'),
    );
    expect(
      await messageOf(client((_) => http.Response('<html></html>', 200))),
      contains('was not understood'),
    );
  });

  test(
    'SystemRepository.checkConnection reports health status without throwing',
    () async {
      final healthy = SystemRepository(
        client((_) => http.Response(jsonEncode({'ok': true}), 200)),
      );
      expect(await healthy.checkConnection(), isTrue);

      final unhealthy = SystemRepository(
        client((_) => http.Response(jsonEncode({'ok': false}), 200)),
      );
      expect(await unhealthy.checkConnection(), isFalse);

      final offline = SystemRepository(
        ApiClient(
          sessionStore: store,
          baseUrl: 'http://test',
          httpClient: MockClient((_) => throw http.ClientException('refused')),
        ),
      );
      expect(await offline.checkConnection(), isFalse);
    },
  );

  test(
    'saves JSON body token when set-cookie header is absent and sends Cookie + Bearer headers',
    () async {
      final api = client(
        (_) => http.Response(
          jsonEncode({'token': 'body.jwt.token', 'user': {'id': 'u1'}}),
          200,
        ),
      );
      await api.post('/api/auth/login', body: {}, authenticated: false);
      await api.get('/api/auth/me');

      expect(store.token, 'body.jwt.token');
      expect(requests.last.headers['Cookie'], 'token=body.jwt.token');
      expect(
        requests.last.headers['Authorization'],
        'Bearer body.jwt.token',
      );
    },
  );
}
