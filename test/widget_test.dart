import 'package:flutter_test/flutter_test.dart';
import 'package:tasbeeh_counter/main.dart';

void main() {
  testWidgets('shows Digital Tasbeeh title', (tester) async {
    await tester.pumpWidget(const TasbeehApp());
    expect(find.text('Digital Tasbeeh'), findsOneWidget);
    expect(find.text('TAP TO COUNT'), findsOneWidget);
  });
}
