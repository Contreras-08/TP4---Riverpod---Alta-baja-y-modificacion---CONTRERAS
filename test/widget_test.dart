import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tp4_dap/main.dart';

void main() {
  testWidgets('App arranca correctamente', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: DestinosApp()));
    await tester.pumpAndSettle();
    expect(find.text('Destinos del Mundo'), findsOneWidget);
  });
}
