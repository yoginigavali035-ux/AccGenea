import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/contact_input.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../state/auth_controller.dart';
import '../widgets/account_policy_links.dart';
import '../widgets/brand_art.dart';
import '../widgets/common.dart';

/// Sign in and account creation screen styled with Deep Teal, Champagne Gold,
/// Emerald Green, and Warm Ivory botanical artwork.
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  static const _deepTeal = Color(0xFF064E46);
  static const _emerald = Color(0xFF07966E);
  static const _warmIvory = Color(0xFFFAF8F1);
  static const _champagneGold = Color(0xFFD8AE55);
  static const _darkText = Color(0xFF172B35);
  static const _secondaryText = Color(0xFF718078);
  static const _softBorder = Color(0xFFC7E9DC);

  final _form = GlobalKey<FormState>();
  final _fullName = TextEditingController();
  final _contact = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _otp = TextEditingController();
  final _newPassword = TextEditingController();
  final _confirmNewPassword = TextEditingController();
  bool _registering = false;
  bool _otpStep = false;
  bool _otpFromOtpOnlyLogin = false;
  bool _forgotStep = false;
  bool _forgotOtpSent = false;
  int _cooldown = 0;
  Timer? _cooldownTimer;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _obscureNewPassword = true;
  bool _obscureConfirmNew = true;
  bool _busy = false;
  String? _error;
  String? _success;

  @override
  void dispose() {
    _cooldownTimer?.cancel();
    _fullName.dispose();
    _contact.dispose();
    _password.dispose();
    _confirm.dispose();
    _otp.dispose();
    _newPassword.dispose();
    _confirmNewPassword.dispose();
    super.dispose();
  }

  void _startCooldown(int seconds) {
    _cooldownTimer?.cancel();
    setState(() => _cooldown = seconds);
    if (seconds <= 0) return;
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_cooldown <= 1) {
        timer.cancel();
        setState(() => _cooldown = 0);
      } else {
        setState(() => _cooldown--);
      }
    });
  }

  Future<void> _submit() async {
    if (_busy) return;
    if (_forgotStep) {
      if (_forgotOtpSent) {
        await _submitForgotPasswordReset();
      } else {
        await _sendForgotPasswordOtp();
      }
      return;
    }
    if (_otpStep) {
      if (_registering) {
        await _verifyRegisterOtp();
      } else {
        await _verifyLoginOtp();
      }
      return;
    }
    if (!_form.currentState!.validate()) return;
    if (_registering) {
      await _sendRegisterOtp();
      return;
    }
    final parsed = parseContactInput(_contact.text);
    if (parsed == null) return;
    if (parsed.kind == RegistrationContactKind.whatsapp) {
      await _sendLoginOtp(parsed);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _success = null;
    });
    final auth = context.read<AuthController>();
    try {
      await auth.login(parsed.email!, _password.text);
    } on ApiException catch (e) {
      if (!mounted) return;
      final lowerMsg = e.message.toLowerCase();
      final unverifiedEmail =
          e.statusCode == 403 && lowerMsg.contains('verify your email');
      if (unverifiedEmail) {
        await _fallbackToSendLoginOtp(parsed, originalError: e.message);
        return;
      }
      if (e.statusCode == 401) {
        await _diagnoseEmailPasswordFailure(parsed, originalError: e.message);
        return;
      }
      setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _diagnoseEmailPasswordFailure(
    ParsedContactInput parsed, {
    required String originalError,
  }) async {
    final auth = context.read<AuthController>();
    try {
      final res = await auth.sendLoginOtpWithNotice(
        email: parsed.email,
        countryCode: parsed.countryCode,
        mobileNumber: parsed.mobileNumber,
        password: _password.text,
      );
      if (!mounted) return;
      if (res.dispatched) {
        setState(() {
          _otpStep = true;
          _otpFromOtpOnlyLogin = false;
        });
        _startCooldown(res.cooldownSeconds);
        return;
      }
      setState(() => _error = originalError);
    } on ApiException catch (probeError) {
      if (!mounted) return;
      final probeMsg = probeError.message.trim();
      final isGenericMismatch =
          probeError.statusCode == 401 &&
          probeMsg.toLowerCase().contains('invalid credentials');
      setState(() {
        _error = isGenericMismatch || probeMsg.isEmpty
            ? originalError
            : probeMsg;
      });
    }
  }

  Future<void> _fallbackToSendLoginOtp(
    ParsedContactInput parsed, {
    required String originalError,
  }) async {
    final auth = context.read<AuthController>();
    try {
      final res = await auth.sendLoginOtpWithNotice(
        email: parsed.email,
        countryCode: parsed.countryCode,
        mobileNumber: parsed.mobileNumber,
        password: _password.text,
      );
      if (!mounted) return;
      if (res.dispatched) {
        setState(() {
          _otpStep = true;
          _otpFromOtpOnlyLogin = false;
        });
        _startCooldown(res.cooldownSeconds);
        return;
      }
      setState(() => _error = originalError);
    } on ApiException catch (otpErr) {
      if (mounted) setState(() => _error = otpErr.message);
    }
  }

  Future<void> _sendOtpOnlyLogin() async {
    final l10n = AppLocalizations.of(context);
    final parsed = parseContactInput(_contact.text);
    if (parsed == null) {
      setState(() => _error = l10n.invalidContactOrEmailError);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _success = null;
    });
    final auth = context.read<AuthController>();
    try {
      final cooldown = await auth.sendPasswordlessLoginOtp(
        email: parsed.email,
        countryCode: parsed.countryCode,
        mobileNumber: parsed.mobileNumber,
      );
      if (!mounted) return;
      setState(() {
        _otpStep = true;
        _otpFromOtpOnlyLogin = true;
      });
      _startCooldown(cooldown);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _sendForgotPasswordOtp() async {
    final l10n = AppLocalizations.of(context);
    final parsed = parseContactInput(_contact.text);
    if (parsed == null) {
      setState(() => _error = l10n.invalidContactOrEmailError);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _success = null;
    });
    final auth = context.read<AuthController>();
    try {
      final cooldown = await auth.sendForgotPasswordOtp(
        email: parsed.email,
        countryCode: parsed.countryCode,
        mobileNumber: parsed.mobileNumber,
      );
      if (!mounted) return;
      setState(() => _forgotOtpSent = true);
      _startCooldown(cooldown);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _submitForgotPasswordReset() async {
    final l10n = AppLocalizations.of(context);
    final parsed = parseContactInput(_contact.text);
    if (parsed == null) {
      setState(() => _error = l10n.invalidContactOrEmailError);
      return;
    }
    final code = _otp.text.trim();
    if (code.length != 6) {
      setState(() => _error = l10n.invalidOtpError);
      return;
    }
    if (_newPassword.text.length < 6) {
      setState(() => _error = l10n.passwordLengthError);
      return;
    }
    if (_newPassword.text != _confirmNewPassword.text) {
      setState(() => _error = l10n.passwordsMismatchError);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _success = null;
    });
    final auth = context.read<AuthController>();
    try {
      final msg = await auth.resetPassword(
        email: parsed.email,
        countryCode: parsed.countryCode,
        mobileNumber: parsed.mobileNumber,
        otp: code,
        newPassword: _newPassword.text,
      );
      if (!mounted) return;
      _otp.clear();
      _newPassword.clear();
      _confirmNewPassword.clear();
      _password.clear();
      _cooldownTimer?.cancel();
      setState(() {
        _forgotStep = false;
        _forgotOtpSent = false;
        _cooldown = 0;
        _success = msg;
      });
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _sendLoginOtp(ParsedContactInput parsed) async {
    setState(() {
      _busy = true;
      _error = null;
      _success = null;
    });
    final auth = context.read<AuthController>();
    try {
      final cooldown = await auth.sendLoginOtp(
        email: parsed.email,
        countryCode: parsed.countryCode,
        mobileNumber: parsed.mobileNumber,
        password: _password.text,
      );
      if (!mounted) return;
      setState(() {
        _otpStep = true;
        _otpFromOtpOnlyLogin = false;
      });
      _startCooldown(cooldown);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _verifyLoginOtp() async {
    final l10n = AppLocalizations.of(context);
    final parsed = parseContactInput(_contact.text);
    if (parsed == null) {
      setState(() => _error = l10n.invalidContactOrEmailError);
      return;
    }
    final code = _otp.text.trim();
    if (code.length != 6) {
      setState(() => _error = l10n.invalidOtpError);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    final auth = context.read<AuthController>();
    try {
      await auth.verifyLoginOtp(
        email: parsed.email,
        countryCode: parsed.countryCode,
        mobileNumber: parsed.mobileNumber,
        otp: code,
      );
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _sendRegisterOtp() async {
    final l10n = AppLocalizations.of(context);
    final parsed = parseContactInput(_contact.text);
    if (parsed == null) {
      setState(() => _error = l10n.invalidContactOrEmailError);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    final auth = context.read<AuthController>();
    try {
      final cooldown = await auth.sendRegistrationOtp(
        email: parsed.email,
        countryCode: parsed.countryCode,
        mobileNumber: parsed.mobileNumber,
        name: _fullName.text,
        otpChannel: parsed.kind.name,
      );
      if (!mounted) return;
      setState(() => _otpStep = true);
      _startCooldown(cooldown);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _verifyRegisterOtp() async {
    final l10n = AppLocalizations.of(context);
    final parsed = parseContactInput(_contact.text);
    if (parsed == null) {
      setState(() => _error = l10n.invalidContactOrEmailError);
      return;
    }
    final code = _otp.text.trim();
    if (code.length != 6) {
      setState(() => _error = l10n.invalidOtpError);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    final auth = context.read<AuthController>();
    try {
      await auth.verifyRegistrationOtp(
        email: parsed.email,
        countryCode: parsed.countryCode,
        mobileNumber: parsed.mobileNumber,
        otp: code,
        name: _fullName.text,
        password: _password.text,
      );
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    OutlineInputBorder border(Color color, [double width = 1.25]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: color, width: width),
        );

    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: _secondaryText, fontSize: 15),
      prefixIcon: Icon(icon, color: _deepTeal, size: 21),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      border: border(_softBorder),
      enabledBorder: border(_softBorder),
      focusedBorder: border(_emerald, 1.8),
      errorBorder: border(const Color(0xFFB91C1C)),
      focusedErrorBorder: border(const Color(0xFFB91C1C), 1.8),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final auth = context.watch<AuthController>();
    final authError = auth.sessionExpired ? l10n.sessionExpired : auth.error;
    // White clock and battery on the green header.
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: _warmIvory,
        body: Stack(
          children: [
            Positioned.fill(
              child: RepaintBoundary(
                child: Image.asset(
                  'assets/images/login_background.png',
                  fit: BoxFit.cover,
                  color: const Color(0x24FFFFFF),
                  colorBlendMode: BlendMode.modulate,
                ),
              ),
            ),
            LayoutBuilder(
              builder: (context, constraints) {
                final compact =
                    constraints.maxHeight < 680 || constraints.maxWidth < 360;
                return SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            RepaintBoundary(
                              child: _BrandingHeader(
                                compact: compact,
                                deepTeal: _deepTeal,
                                gold: _champagneGold,
                                ivory: _warmIvory,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.fromLTRB(
                                20,
                                compact ? 6 : 18,
                                20,
                                compact ? 8 : 12,
                              ),
                              child: Center(
                                child: ConstrainedBox(
                                  constraints: const BoxConstraints(maxWidth: 420),
                                  child: _buildCard(authError, compact),
                                ),
                              ),
                            ),
                          ],
                        ),
                        RepaintBoundary(
                          child: _BottomIllustration(compact: compact),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(String? authError, bool compact) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: EdgeInsets.fromLTRB(22, compact ? 14 : 26, 22, compact ? 12 : 22),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFEFA),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFE7EFE9), width: 1.1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x18064E46),
            blurRadius: 26,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Form(
        key: _form,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _forgotStep
                    ? 'Reset password'
                    : (_registering ? l10n.createAccountTitle : l10n.welcomeBack),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: Brand.headingFont,
                  fontFamilyFallback: Brand.fontFallbacks,
                  fontSize: compact ? 23 : 26,
                  fontWeight: FontWeight.w700,
                  color: _darkText,
                ),
              ),
              const SizedBox(height: 6),
              Center(
                child: Image.asset(
                  'assets/images/section_divider.png',
                  height: 16,
                  fit: BoxFit.contain,
                  excludeFromSemantics: true,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _forgotStep
                    ? 'Enter your registered Email or WhatsApp number to receive a 6-digit reset OTP.'
                    : (_registering
                          ? l10n.registerContactSubtitle
                          : l10n.signInSubtitle),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  color: _secondaryText,
                  height: 1.35,
                ),
              ),
              SizedBox(height: compact ? 10 : 18),
              ErrorBanner(_error ?? authError),
              if (_success != null)
                Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Brand.softGreen,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Brand.mintBorder),
                  ),
                  child: Text(
                    _success!,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Brand.emeraldDeep,
                    ),
                  ),
                ),
              if (_forgotStep) ...[
                _buildForgotPasswordStep(l10n),
              ] else if (_otpStep) ...[
                _buildOtpVerificationStep(l10n),
              ] else ...[
                if (_registering) ...[
                  TextFormField(
                    controller: _fullName,
                    textCapitalization: TextCapitalization.words,
                    autofillHints: const [AutofillHints.name],
                    textInputAction: TextInputAction.next,
                    decoration: _inputDecoration(
                      hint: l10n.fullNameRequired,
                      icon: Icons.person_outline_rounded,
                    ).copyWith(
                      labelText: l10n.fullNameRequired,
                      hintText: l10n.fullNameExampleHint,
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? l10n.fullNameRequiredError
                        : null,
                  ),
                  const SizedBox(height: 14),
                ],
                TextFormField(
                  controller: _contact,
                  keyboardType: TextInputType.text,
                  autocorrect: false,
                  enableSuggestions: false,
                  autofillHints: const [AutofillHints.email],
                  textInputAction: TextInputAction.next,
                  decoration: _inputDecoration(
                    hint: l10n.emailOrWhatsappHint,
                    icon: Icons.mail_outline_rounded,
                  ).copyWith(
                    labelText: _registering
                        ? l10n.emailOrWhatsappLabel
                        : l10n.emailLabel,
                  ),
                  validator: (v) {
                    final parsed = parseContactInput(v ?? '');
                    if (parsed == null) {
                      return _registering
                          ? l10n.invalidContactOrEmailError
                          : l10n.invalidEmailError;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _password,
                  obscureText: _obscurePassword,
                  autofillHints: [
                    _registering
                        ? AutofillHints.newPassword
                        : AutofillHints.password,
                  ],
                  textInputAction: _registering
                      ? TextInputAction.next
                      : TextInputAction.done,
                  onFieldSubmitted: _registering ? null : (_) => _submit(),
                  decoration: _inputDecoration(
                    hint: _registering ? '••••••••' : l10n.passwordLabel,
                    icon: Icons.lock_outline_rounded,
                    suffixIcon: IconButton(
                      tooltip: _obscurePassword
                          ? l10n.showPassword
                          : l10n.hidePassword,
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: _darkText.withValues(alpha: 0.72),
                        size: 20,
                      ),
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                    ),
                  ).copyWith(
                    labelText:
                        _registering ? l10n.passwordMinCharsLabel : null,
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty) {
                      return l10n.passwordRequiredError;
                    }
                    return _registering && v.length < 6
                        ? l10n.passwordLengthError
                        : null;
                  },
                ),
                if (!_registering) ...[
                  const SizedBox(height: 6),
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 2,
                    children: [
                      TextButton.icon(
                        onPressed: _busy ? null : _sendOtpOnlyLogin,
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 4,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        icon: const Icon(
                          Icons.pin_outlined,
                          size: 15,
                          color: _deepTeal,
                        ),
                        label: const Text(
                          'Sign in with OTP instead',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: _deepTeal,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: _busy
                            ? null
                            : () => setState(() {
                                _forgotStep = true;
                                _forgotOtpSent = false;
                                _otp.clear();
                                _error = null;
                                _success = null;
                              }),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 4,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text(
                          'Forgot password?',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: _emerald,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
                if (_registering) ...[
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _confirm,
                    obscureText: _obscureConfirm,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _submit(),
                    decoration: _inputDecoration(
                      hint: '••••••••',
                      icon: Icons.lock_outline_rounded,
                      suffixIcon: IconButton(
                        tooltip: _obscureConfirm
                            ? l10n.showConfirmPassword
                            : l10n.hideConfirmPassword,
                        icon: Icon(
                          _obscureConfirm
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: _darkText.withValues(alpha: 0.72),
                          size: 20,
                        ),
                        onPressed: () =>
                            setState(() => _obscureConfirm = !_obscureConfirm),
                      ),
                    ).copyWith(
                      labelText: l10n.confirmPasswordRequiredLabel,
                    ),
                    validator: (v) => v == _password.text
                        ? null
                        : l10n.passwordsMismatchError,
                  ),
                ],
                SizedBox(height: compact ? 12 : 20),
                FilledButton(
                  onPressed: _busy ? null : _submit,
                  style: FilledButton.styleFrom(
                    backgroundColor: _emerald,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                    elevation: 3,
                    shadowColor: const Color(0x4507966E),
                  ),
                  child: _busy
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.2,
                                color: Colors.white,
                              ),
                            ),
                            if (_registering) ...[
                              const SizedBox(width: 10),
                              Text(l10n.sendingOtp),
                            ],
                          ],
                        )
                      : Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _registering
                                  ? Icons.mark_email_read_outlined
                                  : Icons.login_rounded,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                _registering
                                    ? l10n.sendVerificationOtp
                                    : l10n.signInButton,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                ),
              ],
              const SizedBox(height: 10),
              Center(
                child: TextButton(
                  onPressed: _busy
                      ? null
                      : () => setState(() {
                          _registering = !_registering;
                          _otpStep = false;
                          _otpFromOtpOnlyLogin = false;
                          _forgotStep = false;
                          _forgotOtpSent = false;
                          _otp.clear();
                          _cooldownTimer?.cancel();
                          _cooldown = 0;
                          _error = null;
                          _success = null;
                        }),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                  ),
                  child: Text.rich(
                    TextSpan(
                      style: const TextStyle(fontSize: 14, color: _darkText),
                      children: _registering
                          ? [
                              TextSpan(
                                text: '${l10n.alreadyHaveAccount.trimRight()} ',
                              ),
                              TextSpan(
                                text: l10n.signInButton,
                                style: const TextStyle(
                                  color: _emerald,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ]
                          : [
                              TextSpan(
                                text: '${l10n.dontHaveAccount.trimRight()} ',
                              ),
                              TextSpan(
                                text: l10n.createOneAction,
                                style: const TextStyle(
                                  color: _emerald,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const Center(child: AccountPolicyLinks()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOtpVerificationStep(AppLocalizations l10n) {
    final otpValid = _otp.text.trim().length == 6;
    final target = _contact.text.trim();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Brand.emeraldLight,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Brand.mintBorder),
          ),
          child: Text(
            _registering
                ? l10n.otpSentNotice(target)
                : l10n.loginOtpNotice(target),
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Brand.tealDeep,
              height: 1.35,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          l10n.sixDigitOtpLabel,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: _darkText,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _otp,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.done,
          maxLength: 6,
          textAlign: TextAlign.center,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onChanged: (_) => setState(() {}),
          onSubmitted: (_) {
            if (!_busy && _otp.text.trim().length == 6) {
              if (_registering) {
                _verifyRegisterOtp();
              } else {
                _verifyLoginOtp();
              }
            }
          },
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            letterSpacing: 8,
            color: _darkText,
          ),
          decoration: _inputDecoration(
            hint: '••••••',
            icon: Icons.pin_outlined,
          ).copyWith(counterText: ''),
        ),
        const SizedBox(height: 18),
        FilledButton(
          onPressed: (_busy || !otpValid)
              ? null
              : (_registering ? _verifyRegisterOtp : _verifyLoginOtp),
          style: FilledButton.styleFrom(
            backgroundColor: _emerald,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
            elevation: 3,
            shadowColor: const Color(0x4507966E),
          ),
          child: _busy
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(l10n.verifyingOtp),
                  ],
                )
              : Text(
                  _registering
                      ? l10n.verifyOtpAndCreateAccount
                      : l10n.verifyOtpAndSignIn,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
        ),
        const SizedBox(height: 10),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          children: [
            TextButton(
              onPressed: _busy
                  ? null
                  : () => setState(() {
                      _otpStep = false;
                      _otpFromOtpOnlyLogin = false;
                      _otp.clear();
                      _error = null;
                    }),
              child: Text(
                l10n.editDetailsOrEmail,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: _secondaryText,
                ),
              ),
            ),
            TextButton(
              onPressed: (_busy || _cooldown > 0)
                  ? null
                  : () {
                      if (_registering) {
                        _sendRegisterOtp();
                      } else if (_otpFromOtpOnlyLogin) {
                        _sendOtpOnlyLogin();
                      } else {
                        final parsed = parseContactInput(_contact.text);
                        if (parsed != null) _sendLoginOtp(parsed);
                      }
                    },
              child: Text(
                _cooldown > 0
                    ? l10n.resendOtpInSeconds(_cooldown)
                    : l10n.resendOtp,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: _cooldown > 0 ? _secondaryText : _emerald,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildForgotPasswordStep(AppLocalizations l10n) {
    final otpValid = _otp.text.trim().length == 6;
    final target = _contact.text.trim();
    if (!_forgotOtpSent) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _contact,
            keyboardType: TextInputType.text,
            autocorrect: false,
            enableSuggestions: false,
            decoration: _inputDecoration(
              hint: l10n.emailOrWhatsappHint,
              icon: Icons.mail_outline_rounded,
            ).copyWith(labelText: l10n.emailOrWhatsappLabel),
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: _busy ? null : _sendForgotPasswordOtp,
            style: FilledButton.styleFrom(
              backgroundColor: _emerald,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
            ),
            child: Text(
              _busy ? l10n.sendingOtp : 'Send Reset OTP',
              style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: TextButton(
              onPressed: _busy
                  ? null
                  : () => setState(() {
                      _forgotStep = false;
                      _forgotOtpSent = false;
                      _error = null;
                    }),
              child: const Text(
                'Back to Sign In',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: _secondaryText,
                ),
              ),
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Brand.emeraldLight,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Brand.mintBorder),
          ),
          child: Text(
            l10n.loginOtpNotice(target),
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Brand.tealDeep,
              height: 1.35,
            ),
          ),
        ),
        const SizedBox(height: 14),
        TextField(
          controller: _otp,
          keyboardType: TextInputType.number,
          maxLength: 6,
          textAlign: TextAlign.center,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onChanged: (_) => setState(() {}),
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            letterSpacing: 8,
            color: _darkText,
          ),
          decoration: _inputDecoration(
            hint: '••••••',
            icon: Icons.pin_outlined,
          ).copyWith(labelText: l10n.sixDigitOtpLabel, counterText: ''),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _newPassword,
          obscureText: _obscureNewPassword,
          decoration: _inputDecoration(
            hint: '••••••••',
            icon: Icons.lock_outline_rounded,
            suffixIcon: IconButton(
              tooltip: _obscureNewPassword
                  ? l10n.showPassword
                  : l10n.hidePassword,
              icon: Icon(
                _obscureNewPassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: _darkText.withValues(alpha: 0.72),
                size: 20,
              ),
              onPressed: () =>
                  setState(() => _obscureNewPassword = !_obscureNewPassword),
            ),
          ).copyWith(labelText: l10n.passwordMinCharsLabel),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _confirmNewPassword,
          obscureText: _obscureConfirmNew,
          decoration: _inputDecoration(
            hint: '••••••••',
            icon: Icons.lock_outline_rounded,
            suffixIcon: IconButton(
              tooltip: _obscureConfirmNew
                  ? l10n.showConfirmPassword
                  : l10n.hideConfirmPassword,
              icon: Icon(
                _obscureConfirmNew
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: _darkText.withValues(alpha: 0.72),
                size: 20,
              ),
              onPressed: () =>
                  setState(() => _obscureConfirmNew = !_obscureConfirmNew),
            ),
          ).copyWith(labelText: l10n.confirmPasswordRequiredLabel),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: (_busy || !otpValid) ? null : _submitForgotPasswordReset,
          style: FilledButton.styleFrom(
            backgroundColor: _emerald,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
          ),
          child: Text(
            _busy ? l10n.verifyingOtp : 'Verify OTP & Reset Password',
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 8,
          children: [
            TextButton(
              onPressed: _busy
                  ? null
                  : () => setState(() {
                      _forgotOtpSent = false;
                      _otp.clear();
                      _error = null;
                    }),
              child: Text(
                l10n.editDetailsOrEmail,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: _secondaryText,
                ),
              ),
            ),
            TextButton(
              onPressed: (_busy || _cooldown > 0)
                  ? null
                  : _sendForgotPasswordOtp,
              child: Text(
                _cooldown > 0
                    ? l10n.resendOtpInSeconds(_cooldown)
                    : l10n.resendOtp,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: _cooldown > 0 ? _secondaryText : _emerald,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _BrandingHeader extends StatelessWidget {
  const _BrandingHeader({
    required this.compact,
    required this.deepTeal,
    required this.gold,
    required this.ivory,
  });

  final bool compact;
  final Color deepTeal;
  final Color gold;
  final Color ivory;

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    final leafSize = compact ? 64.0 : 88.0;
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: CustomPaint(
        painter: _CurvedHeaderPainter(fillColor: deepTeal, borderColor: gold),
        child: ClipPath(
          clipper: _CurvedHeaderClipper(),
          child: Stack(
            children: [
              Positioned(
                top: topInset + 2,
                left: -8,
                child: Opacity(
                  opacity: 0.9,
                  child: Transform.rotate(
                    angle: 1.9,
                    child: Image.asset(
                      'assets/images/leaf_left.png',
                      width: leafSize,
                      fit: BoxFit.contain,
                      excludeFromSemantics: true,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: topInset + 2,
                right: -8,
                child: Opacity(
                  opacity: 0.9,
                  child: Transform.rotate(
                    angle: -1.9,
                    child: Image.asset(
                      'assets/images/leaf_right.png',
                      width: leafSize,
                      fit: BoxFit.contain,
                      excludeFromSemantics: true,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  24,
                  topInset + (compact ? 8 : 18),
                  24,
                  compact ? 22 : 36,
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppLogo(size: compact ? 80 : 150),
                      SizedBox(height: compact ? 4 : 8),
                      Text(
                        AppLocalizations.of(context).productIdentity,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: Brand.headingFont,
                          fontFamilyFallback: Brand.fontFallbacks,
                          fontSize: compact ? 17 : 24,
                          fontWeight: FontWeight.w700,
                          color: Brand.goldBright,
                          height: 1.2,
                        ),
                      ),
                      // Short screens keep the space for the form.
                      if (!compact) ...[
                        const SizedBox(height: 4),
                        Image.asset(
                          'assets/images/section_divider.png',
                          height: 18,
                          fit: BoxFit.contain,
                          excludeFromSemantics: true,
                        ),
                      ],
                      const SizedBox(height: 3),
                      BrandTagline(color: ivory, size: compact ? 12 : 13.5),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Path _headerArcPath(Size size) {
  const edgeDrop = 32.0;
  return Path()
    ..moveTo(0, 0)
    ..lineTo(0, size.height - edgeDrop)
    ..quadraticBezierTo(
      size.width / 2,
      size.height + 16,
      size.width,
      size.height - edgeDrop,
    )
    ..lineTo(size.width, 0)
    ..close();
}

class _CurvedHeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) => _headerArcPath(size);

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _CurvedHeaderPainter extends CustomPainter {
  const _CurvedHeaderPainter({
    required this.fillColor,
    required this.borderColor,
  });

  final Color fillColor;
  final Color borderColor;

  @override
  void paint(Canvas canvas, Size size) {
    final path = _headerArcPath(size);
    canvas.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [const Color(0xFF043D37), fillColor, const Color(0xFF095E54)],
        ).createShader(Offset.zero & size),
    );

    const edgeDrop = 32.0;
    final curve = Path()
      ..moveTo(0, size.height - edgeDrop)
      ..quadraticBezierTo(
        size.width / 2,
        size.height + 16,
        size.width,
        size.height - edgeDrop,
      );
    canvas.drawPath(
      curve,
      Paint()
        ..color = borderColor
        ..strokeWidth = 3.2
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _CurvedHeaderPainter old) =>
      old.fillColor != fillColor || old.borderColor != borderColor;
}

class _BottomIllustration extends StatelessWidget {
  const _BottomIllustration({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final artHeight = compact ? 92.0 : 128.0;
    return SizedBox(
      height: artHeight + bottomInset,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned.fill(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Opacity(
                opacity: 0.72,
                child: Image.asset(
                  'assets/images/background_wave.png',
                  width: double.infinity,
                  fit: BoxFit.fitWidth,
                  excludeFromSemantics: true,
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: bottomInset + 4),
            child: Opacity(
              opacity: 0.68,
              child: Image.asset(
                'assets/images/family_illustration.png',
                height: compact ? 84 : 114,
                fit: BoxFit.contain,
                semanticLabel: AppLocalizations.of(context).familyIllustrationLabel,
              ),
            ),
          ),
          Positioned(
            left: -8,
            bottom: bottomInset,
            child: Opacity(
              opacity: 0.88,
              child: Image.asset(
                'assets/images/leaf_left.png',
                width: compact ? 54 : 74,
                fit: BoxFit.contain,
                excludeFromSemantics: true,
              ),
            ),
          ),
          Positioned(
            right: -8,
            bottom: bottomInset,
            child: Opacity(
              opacity: 0.88,
              child: Image.asset(
                'assets/images/leaf_right.png',
                width: compact ? 54 : 74,
                fit: BoxFit.contain,
                excludeFromSemantics: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
