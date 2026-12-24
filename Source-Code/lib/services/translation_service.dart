/// Result returned by a [TranslationService].
class TranslationResult {
  /// Creates a [TranslationResult].
  const TranslationResult({
    required this.translatedText,
    required this.targetLanguageCode,
    required this.isDemoTranslation,
  });

  final String translatedText;
  final String targetLanguageCode;
  final bool isDemoTranslation;
}

/// Abstract interface for translating school updates and messages.
abstract class TranslationService {
  /// Translates [text] into [targetLanguageCode].
  Future<TranslationResult> translate(String text, String targetLanguageCode);
}
