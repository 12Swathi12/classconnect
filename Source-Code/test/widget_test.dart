import 'package:flutter_test/flutter_test.dart';

import 'package:class_connect/app.dart';

void main() {
  testWidgets('Welcome screen shows Teacher and Parent role selection', (WidgetTester tester) async {
    await tester.pumpWidget(const ClassConnectApp());

    expect(find.text('ClassConnect'), findsOneWidget);
    expect(find.text('Continue as Teacher (Demo)'), findsOneWidget);
    expect(find.text('Continue as Parent (Demo)'), findsOneWidget);
  });
}
