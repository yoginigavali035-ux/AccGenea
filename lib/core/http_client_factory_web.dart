import 'package:http/browser_client.dart';
import 'package:http/http.dart' as http;

/// In a browser the httpOnly session cookie is managed by the browser itself.
http.Client createHttpClient() => BrowserClient()..withCredentials = true;

/// Browsers do not reveal why a request failed.
String describeConnectionFailure(Object error, String server) =>
    'Cannot reach the server at $server. Check your connection.';
