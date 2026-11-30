import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/main.dart';

void main() {
  testWidgets('Tela inicial carrega corretamente', (WidgetTester tester) async {
    await tester.pumpWidget(const AgendaPlusApp());

    expect(find.text('TaskFlow'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);
  });
}
