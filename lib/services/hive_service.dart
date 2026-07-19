import 'package:hive_flutter/hive_flutter.dart';

import '../models/note_model.dart';
import '../utils/app_constants.dart';

/// Wraps all Hive-related logic (initialization + CRUD operations) in one
/// place so screens never talk to Hive directly. This keeps the UI code
/// clean and makes the storage layer easy to swap out later if needed.
class HiveService {
  HiveService._();

  static final HiveService instance = HiveService._();

  Box<Note>? _notesBox;

  /// Must be called once before the app starts (see main.dart).
  Future<void> init() async {
    await Hive.initFlutter();

    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(NoteAdapter());
    }

    _notesBox = await Hive.openBox<Note>(AppConstants.notesBoxName);
  }

  Box<Note> get _box {
    final box = _notesBox;
    if (box == null) {
      throw StateError(
        'HiveService not initialized. Call HiveService.instance.init() first.',
      );
    }
    return box;
  }

  /// Returns all notes, most recently created first.
  List<Note> getAllNotes() {
    final notes = _box.values.toList();
    notes.sort((a, b) => b.createdDate.compareTo(a.createdDate));
    return notes;
  }

  Future<void> addNote(Note note) async {
    await _box.add(note);
  }

  Future<void> updateNote(Note note) async {
    // Note extends HiveObject, so it already knows its own key.
    await note.save();
  }

  Future<void> deleteNote(Note note) async {
    await note.delete();
  }
}
