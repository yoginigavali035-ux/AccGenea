import '../core/api_client.dart';
import '../core/api_exception.dart';
import '../core/json.dart';
import '../models/auth_user.dart';

class AuthRepository {
  const AuthRepository(this._api);
  final ApiClient _api;

  Future<AuthUser> register(String email, String password) =>
      _authenticate('/api/auth/register', email, password);

  Future<AuthUser> login(String email, String password) =>
      _authenticate('/api/auth/login', email, password);

  /// Sends a 6-digit OTP to [email] or WhatsApp ([countryCode] + [mobileNumber]).
  Future<int> sendOtp({
    required String purpose,
    String? email,
    String? countryCode,
    String? mobileNumber,
    String? name,
    String? otpChannel,
  }) async {
    final res = await sendOtpDetails(
      purpose: purpose,
      email: email,
      countryCode: countryCode,
      mobileNumber: mobileNumber,
      name: name,
      otpChannel: otpChannel,
    );
    return res.cooldownSeconds;
  }

  /// Sends a 6-digit OTP via `/api/auth/otp/send` and returns delivery notice
  /// and cooldown details.
  Future<({int cooldownSeconds, String message, bool dispatched})>
  sendOtpDetails({
    required String purpose,
    String? email,
    String? countryCode,
    String? mobileNumber,
    String? name,
    String? otpChannel,
  }) async {
    final trimmedName = name?.trim() ?? '';
    final trimmedEmail = email?.trim().toLowerCase() ?? '';
    final trimmedCountry = countryCode?.trim() ?? '';
    final trimmedMobile = mobileNumber?.trim() ?? '';
    final trimmedChannel = otpChannel?.trim() ?? '';
    final json = await _api.post(
      '/api/auth/otp/send',
      body: {
        'purpose': purpose,
        if (trimmedEmail.isNotEmpty) 'email': trimmedEmail,
        if (trimmedCountry.isNotEmpty) 'countryCode': trimmedCountry,
        if (trimmedMobile.isNotEmpty) 'mobileNumber': trimmedMobile,
        if (trimmedName.isNotEmpty) 'name': trimmedName,
        if (trimmedChannel.isNotEmpty) 'otpChannel': trimmedChannel,
      },
      authenticated: false,
    );
    final message = (json['message'] as String? ?? '').trim();
    final hasCooldown = json.containsKey('cooldownSeconds');
    final emailSent = json['emailSent'] == true;
    final whatsappSent = json['whatsappSent'] == true;
    return (
      cooldownSeconds: (json['cooldownSeconds'] as num?)?.toInt() ?? 30,
      message: message,
      dispatched: hasCooldown || emailSent || whatsappSent || message.isNotEmpty,
    );
  }

  /// Verifies email or WhatsApp + password and triggers a 6-digit login OTP.
  Future<int> loginSendOtp({
    String? email,
    String? countryCode,
    String? mobileNumber,
    required String password,
  }) async {
    final result = await loginSendOtpDetails(
      email: email,
      countryCode: countryCode,
      mobileNumber: mobileNumber,
      password: password,
    );
    return result.cooldownSeconds;
  }

  /// Verifies credentials via `/api/auth/login/send-otp` and guarantees a
  /// 6-digit login OTP is dispatched (falling back to `/api/auth/otp/send`
  /// when `/api/auth/login/send-otp` answers `otpRequired: false`).
  Future<({int cooldownSeconds, String message, bool dispatched})>
  loginSendOtpDetails({
    String? email,
    String? countryCode,
    String? mobileNumber,
    required String password,
  }) async {
    final trimmedEmail = email?.trim().toLowerCase() ?? '';
    final trimmedCountry = countryCode?.trim() ?? '';
    final trimmedMobile = mobileNumber?.trim() ?? '';
    final json = await _api.post(
      '/api/auth/login/send-otp',
      body: {
        if (trimmedEmail.isNotEmpty) 'email': trimmedEmail,
        if (trimmedCountry.isNotEmpty) 'countryCode': trimmedCountry,
        if (trimmedMobile.isNotEmpty) 'mobileNumber': trimmedMobile,
        'password': password,
      },
      authenticated: false,
      // Do not persist a session token until OTP verification completes.
      saveToken: false,
    );
    final message = (json['message'] as String? ?? '').trim();
    final hasCooldown = json.containsKey('cooldownSeconds');
    final emailSent = json['emailSent'] == true;
    final whatsappSent = json['whatsappSent'] == true;
    final otpRequired = json['otpRequired'];
    final hasOtpDispatch =
        hasCooldown || emailSent || whatsappSent || message.isNotEmpty;

    if (hasOtpDispatch || otpRequired == true) {
      return (
        cooldownSeconds: (json['cooldownSeconds'] as num?)?.toInt() ?? 30,
        message: message,
        dispatched: true,
      );
    }

    if (json['user'] is Json && otpRequired == false) {
      final parsedUser = _parseAuthUser(json);
      final targetEmail = trimmedEmail.isNotEmpty
          ? trimmedEmail
          : parsedUser.email.trim().toLowerCase();
      final useEmail = targetEmail.isNotEmpty && trimmedMobile.isEmpty;
      return sendOtpDetails(
        purpose: 'login',
        email: useEmail ? targetEmail : null,
        countryCode: useEmail ? null : trimmedCountry,
        mobileNumber: useEmail ? null : trimmedMobile,
      );
    }

    return (
      cooldownSeconds: 30,
      message: message,
      dispatched: false,
    );
  }

  /// Verifies a `forgot_password` OTP and updates the user's password on the backend.
  Future<String> resetPassword({
    String? email,
    String? countryCode,
    String? mobileNumber,
    required String otp,
    required String newPassword,
  }) async {
    final trimmedEmail = email?.trim().toLowerCase() ?? '';
    final trimmedCountry = countryCode?.trim() ?? '';
    final trimmedMobile = mobileNumber?.trim() ?? '';
    final json = await _api.post(
      '/api/auth/forgot-password/reset',
      body: {
        if (trimmedEmail.isNotEmpty) 'email': trimmedEmail,
        if (trimmedCountry.isNotEmpty) 'countryCode': trimmedCountry,
        if (trimmedMobile.isNotEmpty) 'mobileNumber': trimmedMobile,
        'otp': otp.trim(),
        'newPassword': newPassword,
      },
      authenticated: false,
    );
    return json['message'] as String? ??
        'Password reset successfully. You can now sign in with your new password.';
  }

  /// Verifies the 6-digit login OTP and signs in.
  Future<AuthUser> verifyLoginOtp({
    String? email,
    String? countryCode,
    String? mobileNumber,
    required String otp,
  }) async {
    final trimmedEmail = email?.trim().toLowerCase() ?? '';
    final trimmedCountry = countryCode?.trim() ?? '';
    final trimmedMobile = mobileNumber?.trim() ?? '';
    final json = await _api.post(
      '/api/auth/otp/verify',
      body: {
        'purpose': 'login',
        if (trimmedEmail.isNotEmpty) 'email': trimmedEmail,
        if (trimmedCountry.isNotEmpty) 'countryCode': trimmedCountry,
        if (trimmedMobile.isNotEmpty) 'mobileNumber': trimmedMobile,
        'otp': otp.trim(),
      },
      authenticated: false,
    );
    return _parseAuthUser(json);
  }

  /// Verifies the 6-digit registration [otp] and creates the account using the
  /// backend registration contract (Email or WhatsApp OTP).
  Future<AuthUser> verifyRegisterOtp({
    String? email,
    String? countryCode,
    String? mobileNumber,
    required String otp,
    required String name,
    required String password,
    String state = '',
    String region = '',
    String district = '',
    String taluka = '',
    String nativeVillage = '',
  }) async {
    final trimmedEmail = email?.trim().toLowerCase() ?? '';
    final trimmedCountry = countryCode?.trim() ?? '';
    final trimmedMobile = mobileNumber?.trim() ?? '';
    final json = await _api.post(
      '/api/auth/otp/verify',
      body: {
        'purpose': 'register',
        if (trimmedEmail.isNotEmpty) 'email': trimmedEmail,
        if (trimmedCountry.isNotEmpty) 'countryCode': trimmedCountry,
        if (trimmedMobile.isNotEmpty) 'mobileNumber': trimmedMobile,
        'otp': otp.trim(),
        'name': name.trim(),
        'password': password,
        if (state.trim().isNotEmpty) 'state': state.trim(),
        if (region.trim().isNotEmpty) 'region': region.trim(),
        if (district.trim().isNotEmpty) 'district': district.trim(),
        if (taluka.trim().isNotEmpty) 'taluka': taluka.trim(),
        if (nativeVillage.trim().isNotEmpty)
          'nativeVillage': nativeVillage.trim(),
      },
      authenticated: false,
    );
    return _parseAuthUser(json);
  }

  Future<AuthUser> _authenticate(
    String path,
    String email,
    String password,
  ) async {
    final json = await _api.post(
      path,
      body: {'email': email.trim().toLowerCase(), 'password': password},
      authenticated: false,
    );
    return _parseAuthUser(json);
  }

  Future<AuthUser> me() async {
    final json = await _api.get('/api/auth/me');
    return _parseAuthUser(json);
  }

  AuthUser _parseAuthUser(Json json) {
    final rawUser = json['user'];
    if (rawUser is! Json) {
      throw const ApiException(
        'Unexpected account response from server. Please try again.',
      );
    }
    try {
      return AuthUser.fromJson(rawUser);
    } on FormatException {
      throw const ApiException(
        'Unexpected account response from server. Please try again.',
      );
    } on TypeError {
      throw const ApiException(
        'Unexpected account response from server. Please try again.',
      );
    }
  }

  /// Permanently deletes the signed-in account on the server.
  Future<void> deleteAccount() => _api.delete('/api/auth/account');

  Future<void> logout() => _api.post('/api/auth/logout', authenticated: false);
}
