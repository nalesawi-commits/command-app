import 'package:flutter_test/flutter_test.dart';
import 'package:commande_app/main.dart';

void main() {
  testWidgets('Login screen opens successfully', (tester) async {
    await tester.pumpWidget(const CommandeApp());

    expect(find.text("Let's get started"), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}