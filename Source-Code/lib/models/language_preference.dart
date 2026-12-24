/// Represents a supported reading/translation language option.
class LanguagePreference {
  /// Creates a [LanguagePreference].
  const LanguagePreference({
    required this.code,
    required this.displayName,
    required this.nativeName,
    this.isDefault = false,
  });

  final String code;
  final String displayName;
  final String nativeName;
  final bool isDefault;
}
