import 'package:flutter_test/flutter_test.dart';
import 'package:axiom/main.dart';

void main() {
  testWidgets('App renders home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const AxiomApp());
    expect(find.text('days in construction'), findsOneWidget);
  });
}
