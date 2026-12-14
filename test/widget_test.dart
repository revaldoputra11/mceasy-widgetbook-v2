import 'package:flutter_test/flutter_test.dart';
import 'package:mceasy_widgetbook/main.dart';

void main() {
  testWidgets('Widgetbook launches', (WidgetTester tester) async {
    await tester.pumpWidget(const McEasyWidgetbook());
    expect(find.byType(McEasyWidgetbook), findsOneWidget);
  });
}
