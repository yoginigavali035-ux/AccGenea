import '../core/api_client.dart';
import '../core/json.dart';
import '../models/auth_user.dart';

class AuthRepository {
  const AuthRepository(this._api);
  final ApiClient _api;

  Future<AuthUser> register(String email, String password) =>
      _authenticate('/api/auth/register', email, password);

  Future<AuthUser> login(String email, String password) =>
      _authenticate('/api/auth/login', email, password);

  /// Sends a 6-digit OTP to [email] (for `register`, `login`, or
  /// `forgot_password`) and returns the resend cooldown in seconds.
  Future<int> sendOtp({
    required String purpose,
    required String email,
    String? name,
  }) async {
    final trimmedName = name?.trim() ?? '';
    final json = await _api.post(
      '/api/auth/otp/send',
      body: {
        'purpose': purpose,
        'email': email.trim(),
        if (trimmedName.isNotEmpty) 'name': trimmedName,
      },
      authenticated: false,
    );
    return (json['cooldownSeconds'] as num?)?.toInt() ?? 30;
  }

  /// Verifies the 6-digit registration [otp] and creates the account.
  Future<AuthUser> verifyRegisterOtp({
    required String email,
    required String otp,
    required String name,
    required String password,
    String contactNumber = '',
    String currentAddress = '',
    String state = '',
    String region = '',
    String district = '',
    String taluka = '',
    String nativeVillage = '',
  }) async {
    final json = await _api.post(
      '/api/auth/otp/verify',
      body: {
        'purpose': 'register',
        'email': email.trim(),
        'otp': otp.trim(),
        'name': name.trim(),
        'password': password,
        if (contactNumber.trim().isNotEmpty)
          'contactNumber': contactNumber.trim(),
        if (currentAddress.trim().isNotEmpty)
          'currentAddress': currentAddress.trim(),
        if (state.trim().isNotEmpty) 'state': state.trim(),
        if (region.trim().isNotEmpty) 'region': region.trim(),
        if (district.trim().isNotEmpty) 'district': district.trim(),
        if (taluka.trim().isNotEmpty) 'taluka': taluka.trim(),
        if (nativeVillage.trim().isNotEmpty)
          'nativeVillage': nativeVillage.trim(),
      },
      authenticated: false,
    );
    return AuthUser.fromJson(json['user'] as Json);
  }

  Future<AuthUser> _authenticate(
    String path,
    String email,
    String password,
  ) async {
    final json = await _api.post(
      path,
      body: {'email': email.trim(), 'password': password},
      authenticated: false,
    );
    return AuthUser.fromJson(json['user'] as Json);
  }

  Future<AuthUser> me() async {
    final json = await _api.get('/api/auth/me');
    return AuthUser.fromJson(json['user'] as Json);
  }

  /// Permanently deletes the signed-in account on the server.
  Future<void> deleteAccount() => _api.delete('/api/auth/account');

  Future<void> logout() => _api.post('/api/auth/logout', authenticated: false);
}
