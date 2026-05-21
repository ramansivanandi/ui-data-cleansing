import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dukhan_data_cleansing/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: DukhanApp()));
    await tester.pumpAndSettle();
    expect(find.text('My profile data'), findsOneWidget);
  });
}
