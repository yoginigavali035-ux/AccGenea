typedef Json = Map<String, dynamic>;

List<T> parseList<T>(Object? value, T Function(Json) fromJson) => [
  for (final item in value as List? ?? const []) fromJson(item as Json),
];

/// Person dates travel as `YYYY-MM-DD`. Only the calendar date matters, so it
/// is kept in local time and never shifted between time zones.
DateTime? parseDateOnly(Object? value) {
  if (value is! String || value.length < 10) return null;
  return DateTime.tryParse(value.substring(0, 10));
}

String? formatDateOnly(DateTime? date) {
  if (date == null) return null;
  String pad(int n, int width) => n.toString().padLeft(width, '0');
  return '${pad(date.year, 4)}-${pad(date.month, 2)}-${pad(date.day, 2)}';
}

/// A date as shown on cards, such as `5 Mar 1948`.
String? displayDate(DateTime? date) {
  if (date == null) return null;
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  return '${date.day} ${months[date.month - 1]} ${date.year}';
}

/// `createdAt` / `updatedAt`: ISO-8601 in UTC.
DateTime? parseTimestamp(Object? value) =>
    value is String ? DateTime.tryParse(value) : null;

/// Trims text and turns blank input into null, for optional fields.
String? blankToNull(String? value) {
  final trimmed = value?.trim() ?? '';
  return trimmed.isEmpty ? null : trimmed;
}
