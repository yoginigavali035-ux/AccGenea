/// The product's name and wording. These stay the same in every language,
/// like the words inside the logo.
abstract final class AppBrand {
  static const name = 'AccGenea';
  static const category = 'Genealogy';
  static const tagline = 'Preserving Families. Connecting Generations.';

  static const logoAsset = 'assets/images/accgenea_logo.png';

  /// The logo is a round badge on a cream square. These numbers, in pixels of
  /// the file, are the square around the badge's gold ring.
  static const logoFileSize = 1254.0;
  static const logoLeft = 33.5;
  static const logoTop = 21.0;
  static const logoDiameter = 1168.0;
}
