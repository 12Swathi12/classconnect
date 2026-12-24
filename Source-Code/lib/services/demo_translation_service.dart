import 'translation_service.dart';

/// Offline demonstration implementation of [TranslationService].
class DemoTranslationService implements TranslationService {
  /// Creates a [DemoTranslationService].
  const DemoTranslationService();

  @override
  Future<TranslationResult> translate(
    String text,
    String targetLanguageCode,
  ) async {
    if (targetLanguageCode == 'en') {
      return TranslationResult(
        translatedText: text,
        targetLanguageCode: targetLanguageCode,
        isDemoTranslation: false,
      );
    }

    return TranslationResult(
      translatedText: '[Demo Translation • $targetLanguageCode] $text',
      targetLanguageCode: targetLanguageCode,
      isDemoTranslation: true,
    );
  }
}
