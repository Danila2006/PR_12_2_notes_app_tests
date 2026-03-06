import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/note_provider.dart';
import '../models/note.dart';

class NoteFormScreen extends StatefulWidget {
  final Note? note;

  const NoteFormScreen({super.key, this.note});

  @override
  State<NoteFormScreen> createState() => _NoteFormScreenState();
}

class _NoteFormScreenState extends State<NoteFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();

  bool isValid = false;

  @override
  void initState() {
    super.initState();

    if (widget.note != null) {
      _titleController.text = widget.note!.title;
      _bodyController.text = widget.note!.body;
    }

    validate();
  }

  void validate() {
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();

    setState(() {
      isValid = title.isNotEmpty && body.length >= 10;
    });
  }

  void saveNote() {
    if (!_formKey.currentState!.validate()) return;

    final provider = Provider.of<NoteProvider>(context, listen: false);

    if (widget.note == null) {
      provider.addNote(
        _titleController.text.trim(),
        _bodyController.text.trim(),
      );
    } else {
      provider.updateNote(
        widget.note!.id,
        _titleController.text.trim(),
        _bodyController.text.trim(),
      );
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final charCount = _bodyController.text.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? 'Add Note' : 'Edit Note'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                key: const Key('title_field'),
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                ),
                onChanged: (_) => validate(),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Title is required';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                key: const Key('body_field'),
                controller: _bodyController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Body',
                ),
                onChanged: (_) => validate(),
                validator: (value) {
                  if (value == null || value.trim().length < 10) {
                    return 'Minimum 10 characters';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 8),

              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  '$charCount',
                  key: const Key('char_counter'),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                key: const Key('save_button'),
                onPressed: isValid ? saveNote : null,
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}