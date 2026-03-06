import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:pr_12_2/providers/note_provider.dart';
import 'package:pr_12_2/screens/note_form_screen.dart';

Widget createWidget() {
  return ChangeNotifierProvider(
    create: (_) => NoteProvider(),
    child: const MaterialApp(
      home: NoteFormScreen(),
    ),
  );
}

void main() {
  testWidgets('Title validation shows error', (tester) async {
    await tester.pumpWidget(createWidget());

    final form = find.byType(Form);
    expect(form, findsOneWidget);

    final state = tester.state<FormState>(form);
    state.validate();
    await tester.pump();

    expect(find.text('Title is required'), findsOneWidget);
  });

  testWidgets('Body validation minimum length', (tester) async {
    await tester.pumpWidget(createWidget());

    await tester.enterText(find.byKey(const Key('title_field')), 'Test');
    await tester.enterText(find.byKey(const Key('body_field')), 'short');

    final form = find.byType(Form);
    final state = tester.state<FormState>(form);
    state.validate();
    await tester.pump();

    expect(find.text('Minimum 10 characters'), findsOneWidget);
  });
}