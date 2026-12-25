/// Where the existing Genealogy backend is reachable. This is the only place
/// that sets the address.
///
/// The default is the live backend. Endpoint paths already start with `/api`, so
/// give only the origin, without a trailing slash. To use a backend on your PC:
///
/// `flutter run --dart-define=API_BASE_URL=http://<PC address>:5000`
class ApiConfig {
  const ApiConfig._();

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://genealogyapi.acczite.com',
  );

  static const Duration timeout = Duration(seconds: 20);
}
