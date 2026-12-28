enum RegistrationContactKind { email, whatsapp }

class ParsedContactInput {
  const ParsedContactInput({
    required this.kind,
    this.email,
    this.countryCode,
    this.mobileNumber,
    required this.display,
  });

  final RegistrationContactKind kind;
  final String? email;
  final String? countryCode;
  final String? mobileNumber;
  final String display;
}

bool isValidEmailAddress(String raw) =>
    RegExp(r'^\S+@\S+\.\S+$').hasMatch(raw.trim());

/// Mirrors the website's `parseContactInput` (`client/lib/contactUtils.ts`):
/// accepts an Email address or a WhatsApp/mobile number (e.g. `9876543210` or
/// `+91 98765 43210`).
ParsedContactInput? parseContactInput(String raw) {
  final trimmed = raw.trim();
  if (trimmed.isEmpty) return null;

  if (trimmed.contains('@')) {
    if (!isValidEmailAddress(trimmed)) return null;
    final normalized = trimmed.toLowerCase();
    return ParsedContactInput(
      kind: RegistrationContactKind.email,
      email: normalized,
      display: normalized,
    );
  }

  final cleaned = trimmed.replaceAll(RegExp(r'[\s\-()]'), '');
  if (cleaned.startsWith('+')) {
    final match = RegExp(r'^(\+\d{1,3})(\d{7,15})$').firstMatch(cleaned);
    if (match == null) return null;
    if (cleaned.startsWith('+91') && cleaned.length == 13) {
      return ParsedContactInput(
        kind: RegistrationContactKind.whatsapp,
        countryCode: '+91',
        mobileNumber: cleaned.substring(3),
        display: cleaned,
      );
    }
    if (cleaned.startsWith('+44') &&
        cleaned.length >= 13 &&
        cleaned.length <= 14) {
      return ParsedContactInput(
        kind: RegistrationContactKind.whatsapp,
        countryCode: '+44',
        mobileNumber: cleaned.substring(3),
        display: cleaned,
      );
    }
    return ParsedContactInput(
      kind: RegistrationContactKind.whatsapp,
      countryCode: match.group(1),
      mobileNumber: match.group(2),
      display: cleaned,
    );
  }

  // Only allow digits and formatting separators when not an email.
  if (RegExp(r'[A-Za-z]').hasMatch(trimmed)) return null;

  final digits = cleaned.replaceAll(RegExp(r'\D'), '');
  if (digits.length < 7 || digits.length > 15) return null;

  if (digits.length == 12 && digits.startsWith('91')) {
    return ParsedContactInput(
      kind: RegistrationContactKind.whatsapp,
      countryCode: '+91',
      mobileNumber: digits.substring(2),
      display: '+$digits',
    );
  }

  return ParsedContactInput(
    kind: RegistrationContactKind.whatsapp,
    countryCode: '+91',
    mobileNumber: digits,
    display: '+91$digits',
  );
}
