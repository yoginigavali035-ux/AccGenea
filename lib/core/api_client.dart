import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

import 'api_config.dart';
import 'api_exception.dart';
import 'http_client_factory.dart';
import 'json.dart';
import 'session_store.dart';

/// The single entry point for HTTP calls to the backend.
///
/// The backend authenticates with an httpOnly cookie named `token`. Outside
/// the browser there is no cookie jar, so the token is read from `Set-Cookie`,
/// stored in [SessionStore] and sent back in the `Cookie` header.
class ApiClient {
  ApiClient({
    required SessionStore sessionStore,
    http.Client? httpClient,
    this.baseUrl = ApiConfig.baseUrl,
    this.timeout = ApiConfig.timeout,
  }) : _store = sessionStore,
       _http = httpClient ?? createHttpClient();

  final SessionStore _store;
  final http.Client _http;
  final String baseUrl;
  final Duration timeout;

  /// Called when an authenticated request is answered with 401.
  VoidCallback? onUnauthorized;

  String? _token;

  static final _tokenCookie = RegExp(r'(?:^|,\s*)token=([^;,]*)');

  /// Loads the saved token. Returns false when there is certainly no session.
  Future<bool> restoreSession() async {
    if (kIsWeb) return true; // Only the browser knows; ask the backend.
    _token = await _store.read();
    return _token != null;
  }

  Future<void> clearSession() async {
    _token = null;
    if (!kIsWeb) await _store.clear();
  }

  Future<Json> get(
    String path, {
    Map<String, String>? query,
    bool authenticated = true,
  }) => _send('GET', path, query: query, authenticated: authenticated);

  Future<Json> post(
    String path, {
    Json? body,
    bool authenticated = true,
    bool saveToken = true,
  }) => _send(
    'POST',
    path,
    body: body,
    authenticated: authenticated,
    saveToken: saveToken,
  );

  Future<Json> patch(String path, {required Json body}) =>
      _send('PATCH', path, body: body);

  Future<Json> delete(String path) => _send('DELETE', path);

  /// Fetches raw binary bytes (such as a member's profile photo).
  Future<Uint8List> getBytes(String path, {bool authenticated = true}) async {
    if (path.startsWith('data:')) {
      return UriData.fromUri(Uri.parse(path)).contentAsBytes();
    }
    final resolved = path.startsWith('http://') || path.startsWith('https://')
        ? path
        : (path.startsWith('/') ? '$baseUrl$path' : '$baseUrl/$path');
    final uri = Uri.parse(resolved);
    final baseUri = Uri.parse(baseUrl);
    final sameOrigin =
        uri.host.isEmpty ||
        uri.host.toLowerCase() == baseUri.host.toLowerCase();
    final request = http.Request('GET', uri);
    final sentToken = (authenticated && sameOrigin) ? _token : null;
    if (sentToken != null) {
      request.headers['Cookie'] = 'token=$sentToken';
      request.headers['Authorization'] = 'Bearer $sentToken';
    }

    final http.Response response;
    try {
      response = await _http
          .send(request)
          .then(http.Response.fromStream)
          .timeout(timeout);
    } on TimeoutException {
      throw ApiException(
        'The server at $baseUrl did not respond in time. Check that it is '
        'running and that this device is on the same network.',
      );
    } on Exception catch (e) {
      throw ApiException(describeConnectionFailure(e, baseUrl));
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      if (response.statusCode == 401 && authenticated && sentToken == _token) {
        onUnauthorized?.call();
      }
      final data = _decode(response);
      throw ApiException(
        data?['message'] as String? ??
            'Failed to load resource (HTTP ${response.statusCode}).',
        statusCode: response.statusCode,
      );
    }
    return response.bodyBytes;
  }

  /// Uploads a binary file as `multipart/form-data`.
  Future<Json> postMultipart(
    String path, {
    required String fieldName,
    required Uint8List bytes,
    required String filename,
    String contentType = 'image/jpeg',
    bool authenticated = true,
  }) async {
    final uri = Uri.parse('$baseUrl$path');
    final request = http.MultipartRequest('POST', uri)
      ..headers['Accept'] = 'application/json';
    final sentToken = authenticated ? _token : null;
    if (sentToken != null) {
      request.headers['Cookie'] = 'token=$sentToken';
      request.headers['Authorization'] = 'Bearer $sentToken';
    }

    MediaType? mediaType;
    try {
      mediaType = MediaType.parse(contentType);
    } on FormatException {
      mediaType = MediaType('image', 'jpeg');
    }

    request.files.add(
      http.MultipartFile.fromBytes(
        fieldName,
        bytes,
        filename: filename,
        contentType: mediaType,
      ),
    );

    final http.Response response;
    try {
      response = await _http
          .send(request)
          .then(http.Response.fromStream)
          .timeout(timeout);
    } on TimeoutException {
      throw ApiException(
        'The upload timed out while talking to $baseUrl. Please try again.',
      );
    } on Exception catch (e) {
      throw ApiException(describeConnectionFailure(e, baseUrl));
    }

    debugPrint('[API] POST multipart $uri -> ${response.statusCode}');
    final data = _decode(response);
    await _saveTokenFrom(response, body: data);
    if (response.statusCode < 200 || response.statusCode >= 300) {
      if (response.statusCode == 401 && authenticated && sentToken == _token) {
        onUnauthorized?.call();
      }
      throw ApiException(
        _errorMessageForStatus(
          response.statusCode,
          data,
          fallback: 'Upload failed (HTTP ${response.statusCode}).',
        ),
        statusCode: response.statusCode,
      );
    }
    if (data == null) {
      throw ApiException(
        'The reply from $baseUrl was not understood. Check that this is the '
        'address of the backend.',
      );
    }
    return data;
  }

  Future<Json> _send(
    String method,
    String path, {
    Map<String, String>? query,
    Json? body,
    bool authenticated = true,
    bool saveToken = true,
  }) async {
    final uri = Uri.parse('$baseUrl$path').replace(queryParameters: query);
    final request = http.Request(method, uri)
      ..headers['Accept'] = 'application/json';
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final sentToken = authenticated ? _token : null;
    if (sentToken != null) {
      request.headers['Cookie'] = 'token=$sentToken';
      request.headers['Authorization'] = 'Bearer $sentToken';
    }

    final http.Response response;
    try {
      response = await _http
          .send(request)
          .then(http.Response.fromStream)
          .timeout(timeout);
    } on TimeoutException {
      final message =
          'The server at $baseUrl did not respond in time. Check that it is '
          'running and that this device is on the same network.';
      debugPrint('[API] $method $uri -> TIMEOUT: $message');
      throw ApiException(message);
    } on Exception catch (e) {
      final message = describeConnectionFailure(e, baseUrl);
      debugPrint('[API] $method $uri -> FAILED ($e): $message');
      throw ApiException(message);
    }

    debugPrint('[API] $method $uri -> ${response.statusCode}');

    final data = _decode(response);
    if (saveToken) {
      await _saveTokenFrom(response, body: data);
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      // Ignore a late 401 that belongs to a session already replaced.
      if (response.statusCode == 401 && authenticated && sentToken == _token) {
        onUnauthorized?.call();
      }
      throw ApiException(
        _errorMessageForStatus(
          response.statusCode,
          data,
          fallback: 'Something went wrong (HTTP ${response.statusCode}).',
        ),
        statusCode: response.statusCode,
      );
    }
    if (data == null) {
      throw ApiException(
        'The reply from $baseUrl was not understood. Check that this is the '
        'address of the backend.',
      );
    }
    return data;
  }

  String _errorMessageForStatus(
    int statusCode,
    Json? data, {
    required String fallback,
  }) {
    final serverMessage = (data?['message'] as String? ?? '').trim();
    if (statusCode >= 500) {
      // Preserve explicit gateway/delivery notices (e.g. 502 OTP failure) while
      // shielding raw HTTP 500 server error details.
      if ((statusCode == 502 || statusCode == 503 || statusCode == 504) &&
          serverMessage.isNotEmpty) {
        return serverMessage;
      }
      return 'The server had a problem (HTTP $statusCode). '
          'Please try again later.';
    }
    return serverMessage.isNotEmpty ? serverMessage : fallback;
  }

  Json? _decode(http.Response response) {
    try {
      final data = jsonDecode(utf8.decode(response.bodyBytes));
      return data is Json ? data : null;
    } on FormatException {
      return null;
    }
  }

  Future<void> _saveTokenFrom(http.Response response, {Json? body}) async {
    if (kIsWeb) return;
    final header = response.headers['set-cookie'];
    final cookieToken = header == null
        ? null
        : _tokenCookie.firstMatch(header)?.group(1);
    final bodyToken = body?['token'] is String ? (body!['token'] as String).trim() : null;
    final token = (cookieToken != null && cookieToken.isNotEmpty)
        ? cookieToken
        : bodyToken;
    // An empty value is the backend clearing the cookie on logout, which
    // AuthController handles through clearSession.
    if (token == null || token.isEmpty) return;
    _token = token;
    await _store.write(token);
  }
}
