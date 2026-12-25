import 'dart:io';

import 'package:http/http.dart' as http;

http.Client createHttpClient() => http.Client();

/// Explains why no response was received from [server].
String describeConnectionFailure(Object error, String server) {
  if (error is TlsException) {
    return 'A secure connection to $server could not be established.';
  }
  if (error is SocketException) {
    final code = error.osError?.errorCode;
    // Error numbers of Linux/Android, Apple systems and Windows.
    if (const {111, 61, 1225, 10061}.contains(code)) {
      return 'The server at $server is not running. Start it and try again.';
    }
    if (const {101, 51, 1231, 10051}.contains(code)) {
      return 'No network connection. Turn on Wi-Fi or mobile data.';
    }
    if (const {113, 65, 1232, 10065}.contains(code)) {
      return 'The server at $server was not found on this network. Check '
          'that this device is on the same Wi-Fi as the server.';
    }
    if (error.message.startsWith('Failed host lookup')) {
      return 'The address $server could not be found. Check your internet '
          'connection.';
    }
  }
  return 'Cannot reach the server at $server. Check your connection.';
}
