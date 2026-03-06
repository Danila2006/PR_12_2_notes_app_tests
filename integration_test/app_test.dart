import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:pr_12_2/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Full user flow', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('title_field')), 'My Note');
    await tester.enterText(
      find.byKey(const Key('body_field')),
      'This is my first note body text',
    );
    await tester.pump();

    await tester.tap(find.byKey(const Key('save_button')));
    await tester.pumpAndSettle();

    expect(find.text('My Note'), findsOneWidget);

    await tester.longPress(find.text('My Note'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('edit_button')));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('title_field')), 'Updated Note');
    await tester.pump();

    await tester.tap(find.byKey(const Key('save_button')));
    await tester.pumpAndSettle();

    expect(find.text('Updated Note'), findsOneWidget);

    await tester.drag(find.text('Updated Note'), const Offset(500, 0));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('confirm_delete_button')));
    await tester.pumpAndSettle();

    expect(find.text('No notes yet'), findsOneWidget);
  });
}