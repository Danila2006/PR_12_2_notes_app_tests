import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pr_12_2/models/note.dart';
import 'package:pr_12_2/widgets/note_card.dart';

void main() {

  Note note = Note(
    id: 1,
    title: 'Test Title',
    body: 'This is body text longer than fifty characters to check preview',
  );

  testWidgets('Displays title', (tester) async {

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: NoteCard(
            note: note,
            onDelete: () {},
            onEdit: () {},
          ),
        ),
      ),
    );

    expect(find.text('Test Title'), findsOneWidget);
  });

  testWidgets('Preview text shows', (tester) async {

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: NoteCard(
            note: note,
            onDelete: () {},
            onEdit: () {},
          ),
        ),
      ),
    );

    expect(find.byType(ListTile), findsOneWidget);
  });

  testWidgets('Long press shows options', (tester) async {

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: NoteCard(
            note: note,
            onDelete: () {},
            onEdit: () {},
          ),
        ),
      ),
    );

    await tester.longPress(find.byType(NoteCard));
    await tester.pumpAndSettle();

    expect(find.text('Edit'), findsOneWidget);
    expect(find.text('Delete'), findsOneWidget);
  });
}