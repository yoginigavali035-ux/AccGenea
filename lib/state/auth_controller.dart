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

  /// Contact and origin location details entered during registration so
  /// Onboarding can pre-fill them when creating the user's self profile.
  String pendingContactNumber = '';
  String pendingCurrentAddress = '';
  String pendingState = '';
  String pendingRegion = '';
  String pendingDistrict = '';
  String pendingTaluka = '';
  String pendingNativeVillage = '';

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

  Future<void> register(String email, String password) async =>
      _set(await _repository.register(email, password));

  Future<int> sendRegistrationOtp({
    required String email,
    required String name,
  }) => _repository.sendOtp(purpose: 'register', email: email, name: name);

  Future<void> verifyRegistrationOtp({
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
    final created = await _repository.verifyRegisterOtp(
      email: email,
      otp: otp,
      name: name,
      password: password,
      contactNumber: contactNumber,
      currentAddress: currentAddress,
      state: state,
      region: region,
      district: district,
      taluka: taluka,
      nativeVillage: nativeVillage,
    );
    pendingContactNumber = contactNumber.trim();
    pendingCurrentAddress = currentAddress.trim();
    pendingState = state.trim();
    pendingRegion = region.trim();
    pendingDistrict = district.trim();
    pendingTaluka = taluka.trim();
    pendingNativeVillage = nativeVillage.trim();
    _set(created);
  }

  /// Re-reads membership, for example after a join request was approved.
  Future<void> refresh() async => _set(await _repository.me());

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
    pendingContactNumber = '';
    pendingCurrentAddress = '';
    pendingState = '';
    pendingRegion = '';
    pendingDistrict = '';
    pendingTaluka = '';
    pendingNativeVillage = '';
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
