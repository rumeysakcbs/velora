import 'package:flutter_test/flutter_test.dart';
import 'package:velora/main.dart';

void main() {
  testWidgets('VELORA home screen displays correctly', (tester) async {
    await tester.pumpWidget(const VeloraApp());

    expect(find.text('VELORA'), findsOneWidget);
    expect(find.text('Timeless Elegance'), findsOneWidget);
  });
}
