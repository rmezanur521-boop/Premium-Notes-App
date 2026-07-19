import 'package:flutter/material.dart';

import '../models/note_model.dart';
import '../services/hive_service.dart';
import '../utils/app_constants.dart';
import '../widgets/note_card.dart';
import 'add_note_screen.dart';
import 'edit_note_screen.dart';

/// The main screen of the app. Shows every saved note in a scrollable list
/// and provides navigation to the Add / Edit screens.
///
/// State management: plain `setState` only, as required. Notes are re-read
/// from Hive and stored in a local list every time something changes.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Note> _notes = [];

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  void _loadNotes() {
    setState(() {
      _notes = HiveService.instance.getAllNotes();
    });
  }

  Future<void> _goToAddNote() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const AddNoteScreen()),
    );
    _loadNotes();
  }

  Future<void> _goToEditNote(Note note) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => EditNoteScreen(note: note)),
    );
    _loadNotes();
  }

  Future<void> _confirmDelete(Note note) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete note?'),
        content: Text('Are you sure you want to delete "${note.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await HiveService.instance.deleteNote(note);
      _loadNotes();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.homeTitle)),
      body: _notes.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.screenPadding),
                child: Text(
                  AppConstants.emptyNotesMessage,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(AppConstants.screenPadding),
              itemCount: _notes.length,
              itemBuilder: (context, index) {
                final note = _notes[index];
                return NoteCard(
                  note: note,
                  onEdit: () => _goToEditNote(note),
                  onDelete: () => _confirmDelete(note),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _goToAddNote,
        child: const Icon(Icons.add),
      ),
    );
  }
}
