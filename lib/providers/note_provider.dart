import 'package:flutter/material.dart';
import '../models/note.dart';

class NoteProvider extends ChangeNotifier {
  final List<Note> _notes = [];
  int _nextId = 1;

  List<Note> get notes => List.unmodifiable(_notes);

  void addNote(String title, String body) {
    final note = Note(
      id: _nextId++,
      title: title,
      body: body,
    );
    _notes.add(note);
    notifyListeners();
  }

  void updateNote(int id, String title, String body) {
    final note = _notes.firstWhere((n) => n.id == id);
    note.title = title;
    note.body = body;
    notifyListeners();
  }

  void deleteNote(int id) {
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
  }

  void clearNotes() {
    _notes.clear();
    _nextId = 1;
    notifyListeners();
  }
}