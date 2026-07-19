import 'package:flutter/material.dart';

import '../models/note_model.dart';
import '../services/hive_service.dart';
import '../utils/app_constants.dart';

/// Screen used to edit an existing note.
/// The note's current title and description are preloaded into the fields.
/// Saving updates the same Hive entry (via `note.save()` inside HiveService).
class EditNoteScreen extends StatefulWidget {
  final Note note;

  const EditNoteScreen({super.key, required this.note});

  @override
  State<EditNoteScreen> createState() => _EditNoteScreenState();
}

class _EditNoteScreenState extends State<EditNoteScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note.title);
    _descriptionController =
        TextEditingController(text: widget.note.description);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _updateNote() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    widget.note
      ..title = _titleController.text.trim()
      ..description = _descriptionController.text.trim();

    await HiveService.instance.updateNote(widget.note);

    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.editNoteTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.screenPadding),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleController,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: AppConstants.titleHint,
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return AppConstants.titleRequiredMessage;
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppConstants.fieldSpacing),
              TextFormField(
                controller: _descriptionController,
                textCapitalization: TextCapitalization.sentences,
                minLines: 5,
                maxLines: 10,
                decoration: const InputDecoration(
                  labelText: AppConstants.descriptionHint,
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: AppConstants.fieldSpacing * 1.5),
              ElevatedButton(
                onPressed: _isSaving ? null : _updateNote,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: _isSaving
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text(AppConstants.updateButtonLabel),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
