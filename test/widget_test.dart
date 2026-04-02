import 'package:biosync/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Bio-Sync app renders dashboard shell', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: BioSyncApp()));

    expect(find.text('Bio-Sync'), findsOneWidget);
  });
}
