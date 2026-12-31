import 'package:flutter/foundation.dart';

import '../core/api_client.dart';
import '../core/api_exception.dart';
import '../models/auth_user.dart';
import '../repositories/auth_repository.dart';

enum AuthStatus { loading, unreachable, signedOut, signedIn }

class AuthController extends ChangeNotifier {
  AuthController(this._api, this._repository) {
    _api.onUnauthorized = () => _endSession(
      'Your session has expired. Please sign in again.',
      true,
    );
  }

  final ApiClient _api;
  final AuthRepository _repository;

  AuthStatus status = AuthStatus.loading;
  AuthUser? user;

  /// Why the session could not be checked or has ended.
  String? error;
  bool sessionExpired = false;

  /// Resumes the saved session, if any, when the app starts.
  Future<void> restore() async {
    status = AuthStatus.loading;
    notifyListeners();
    if (!await _api.restoreSession()) {
      debugPrint('[Auth] No saved session -> signedOut');
      _set(null);
      return;
    }
    try {
      final restored = await _repository.me();
      debugPrint('[Auth] Session restored -> signedIn');
      _set(restored);
    } on ApiException catch (e) {
      if (e.isUnauthorized) {
        debugPrint('[Auth] Saved session expired -> signedOut');
        return; // Handled by _endSession.
      }
      if (e.isForbidden) {
        debugPrint('[Auth] Saved session forbidden -> signedOut (${e.message})');
        await _endSession(e.message);
        return;
      }
      debugPrint(
        '[Auth] Could not reach backend -> unreachable (${e.message})',
      );
      error = e.message;
      status = AuthStatus.unreachable;
      notifyListeners();
    }
  }

  Future<void> login(String email, String password) async =>
      _set(await _repository.login(email, password));

  Future<int> sendLoginOtp({
    String? email,
    String? countryCode,
    String? mobileNumber,
    required String password,
  }) => _repository.loginSendOtp(
    email: email,
    countryCode: countryCode,
    mobileNumber: mobileNumber,
    password: password,
  );

  Future<({int cooldownSeconds, String message, bool dispatched})>
  sendLoginOtpWithNotice({
    String? email,
    String? countryCode,
    String? mobileNumber,
    required String password,
  }) => _repository.loginSendOtpDetails(
    email: email,
    countryCode: countryCode,
    mobileNumber: mobileNumber,
    password: password,
  );

  Future<int> sendPasswordlessLoginOtp({
    String? email,
    String? countryCode,
    String? mobileNumber,
  }) => _repository.sendOtp(
    purpose: 'login',
    email: email,
    countryCode: countryCode,
    mobileNumber: mobileNumber,
  );

  Future<int> sendForgotPasswordOtp({
    String? email,
    String? countryCode,
    String? mobileNumber,
  }) => _repository.sendOtp(
    purpose: 'forgot_password',
    email: email,
    countryCode: countryCode,
    mobileNumber: mobileNumber,
  );

  Future<String> resetPassword({
    String? email,
    String? countryCode,
    String? mobileNumber,
    required String otp,
    required String newPassword,
  }) => _repository.resetPassword(
    email: email,
    countryCode: countryCode,
    mobileNumber: mobileNumber,
    otp: otp,
    newPassword: newPassword,
  );

  Future<void> verifyLoginOtp({
    String? email,
    String? countryCode,
    String? mobileNumber,
    required String otp,
  }) async {
    final signedIn = await _repository.verifyLoginOtp(
      email: email,
      countryCode: countryCode,
      mobileNumber: mobileNumber,
      otp: otp,
    );
    _set(signedIn);
  }

  Future<void> register(String email, String password) async =>
      _set(await _repository.register(email, password));

  Future<int> sendRegistrationOtp({
    String? email,
    String? countryCode,
    String? mobileNumber,
    required String name,
    String? otpChannel,
  }) => _repository.sendOtp(
    purpose: 'register',
    email: email,
    countryCode: countryCode,
    mobileNumber: mobileNumber,
    name: name,
    otpChannel: otpChannel,
  );

  Future<void> verifyRegistrationOtp({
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
    final created = await _repository.verifyRegisterOtp(
      email: email,
      countryCode: countryCode,
      mobileNumber: mobileNumber,
      otp: otp,
      name: name,
      password: password,
      state: state,
      region: region,
      district: district,
      taluka: taluka,
      nativeVillage: nativeVillage,
    );
    _set(created);
  }

  /// Re-reads membership, for example after a join request was approved.
  Future<void> refresh() async {
    try {
      _set(await _repository.me());
    } on ApiException catch (e) {
      if (e.isForbidden) {
        await _endSession(e.message);
      }
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      await _repository.logout();
    } on ApiException {
      // Only a browser needs the server to drop the cookie; elsewhere the
      // token is removed from this device below.
      if (kIsWeb) rethrow;
    }
    await _endSession();
  }

  /// Deletes the account on the server. The session is kept until
  /// [endDeletedSession], so the caller can close its dialog first.
  Future<void> deleteAccount() => _repository.deleteAccount();

  Future<void> endDeletedSession() => _endSession();

  Future<void> _endSession([String? reason, bool expired = false]) async {
    await _api.clearSession();
    _set(null, reason, expired);
  }

  void _set(AuthUser? value, [String? message, bool expired = false]) {
    user = value;
    error = message;
    sessionExpired = expired;
    status = value == null ? AuthStatus.signedOut : AuthStatus.signedIn;
    notifyListeners();
  }
}
