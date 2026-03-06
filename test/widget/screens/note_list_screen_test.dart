import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:pr_12_2/providers/note_provider.dart';
import 'package:pr_12_2/screens/note_list_screen.dart';

void main() {

  testWidgets('Shows empty state', (tester) async {

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => NoteProvider(),
        child: const MaterialApp(
          home: NoteListScreen(),
        ),
      ),
    );

    expect(find.text('No notes yet'), findsOneWidget);
  });

  testWidgets('Shows note list when data exists', (tester) async {

    final provider = NoteProvider();
    provider.addNote('Title', 'Body text more than ten chars');

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: provider,
        child: const MaterialApp(
          home: NoteListScreen(),
        ),
      ),
    );

    expect(find.byType(ListTile), findsOneWidget);
  });

  testWidgets('FAB button exists', (tester) async {

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => NoteProvider(),
        child: const MaterialApp(
          home: NoteListScreen(),
        ),
      ),
    );

    expect(find.byIcon(Icons.add), findsOneWidget);
  });

  testWidgets('Multiple notes show correct count', (tester) async {

    final provider = NoteProvider();

    provider.addNote('A', '12345678910');
    provider.addNote('B', '12345678910');

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: provider,
        child: const MaterialApp(
          home: NoteListScreen(),
        ),
      ),
    );

    expect(find.byType(ListTile), findsNWidgets(2));
  });
}