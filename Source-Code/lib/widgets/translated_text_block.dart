import 'package:material_ui/material_ui.dart';

/// Displays original and translated text with a demo-translation indicator.
class TranslatedTextBlock extends StatelessWidget {
  /// Creates a [TranslatedTextBlock].
  const TranslatedTextBlock({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text);
  }
}
