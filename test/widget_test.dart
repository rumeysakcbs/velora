import 'package:flutter_test/flutter_test.dart';
import 'package:velora/main.dart';

void main() {
  testWidgets('VELORA home screen displays correctly', (tester) async {
    await tester.pumpWidget(const VeloraApp());
    await tester.pumpAndSettle();

    expect(find.text('VELORA'), findsOneWidget);
    expect(find.text('Featured Pieces'), findsOneWidget);
    expect(find.text('Find your perfect style'), findsOneWidget);
  });
}
