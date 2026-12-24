import '../models/language_preference.dart';

/// Fictional demonstration seed data for ClassConnect.
class SeedData {
  SeedData._();

  /// Supported demonstration languages.
  static const List<LanguagePreference> languages = <LanguagePreference>[
    LanguagePreference(
      code: 'en',
      displayName: 'English',
      nativeName: 'English',
      isDefault: true,
    ),
    LanguagePreference(code: 'hi', displayName: 'Hindi', nativeName: 'हिन्दी'),
    LanguagePreference(code: 'es', displayName: 'Spanish', nativeName: 'Español'),
    LanguagePreference(code: 'ta', displayName: 'Tamil', nativeName: 'தமிழ்'),
    LanguagePreference(code: 'kn', displayName: 'Kannada', nativeName: 'ಕನ್ನಡ'),
  ];
}
