import 'package:flutter_test/flutter_test.dart';
import 'package:taller1/main.dart';

void main() {
  testWidgets('La app de películas inicia correctamente', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CineApp());
    expect(find.text('Bienvenido'), findsOneWidget);
  });
}
