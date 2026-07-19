import 'package:hive_flutter/hive_flutter.dart';

import '../core/enums/note_enums.dart';
import '../models/note_model.dart';

/// Wraps all Hive-related logic (init + CRUD + search/sort/filter/stats)
/// so screens never talk to Hive directly.
class NoteService {
  NoteService._();

  static final NoteService instance = NoteService._();

  static const String notesBoxName = 'notes_box';

  Box<Note>? _notesBox;

  Future<void> init() async {
    await Hive.initFlutter();

    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(NoteAdapter());
    }

    _notesBox = await Hive.openBox<Note>(notesBoxName);
  }

  Box<Note> get _box {
    final box = _notesBox;
    if (box == null) {
      throw StateError('NoteService not initialized. Call init() first.');
    }
    return box;
  }

  Future<void> addNote(Note note) async => _box.add(note);

  Future<void> updateNote(Note note) async {
    note.lastUpdatedDate = DateTime.now();
    await note.save();
  }

  Future<void> deleteNote(Note note) async => note.delete();

  Future<void> togglePin(Note note) async {
    note.isPinned = !note.isPinned;
    await note.save();
  }

  Future<void> toggleFavorite(Note note) async {
    note.isFavorite = !note.isFavorite;
    await note.save();
  }

  /// Returns notes after applying search query, filter, and sort —
  /// pinned notes always float to the top regardless of sort choice.
  List<Note> getNotes({
    String query = '',
    FilterType filter = FilterType.all,
    SortType sort = SortType.newestFirst,
  }) {
    List<Note> notes = _box.values.toList();

    if (query.trim().isNotEmpty) {
      final q = query.trim().toLowerCase();
      notes = notes
          .where((n) =>
              n.title.toLowerCase().contains(q) ||
              n.description.toLowerCase().contains(q))
          .toList();
    }

    switch (filter) {
      case FilterType.favorites:
        notes = notes.where((n) => n.isFavorite).toList();
        break;
      case FilterType.pinned:
        notes = notes.where((n) => n.isPinned).toList();
        break;
      case FilterType.all:
        break;
    }

    switch (sort) {
      case SortType.newestFirst:
        notes.sort((a, b) => b.createdDate.compareTo(a.createdDate));
        break;
      case SortType.oldestFirst:
        notes.sort((a, b) => a.createdDate.compareTo(b.createdDate));
        break;
      case SortType.titleAZ:
        notes.sort(
            (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
        break;
      case SortType.titleZA:
        notes.sort(
            (a, b) => b.title.toLowerCase().compareTo(a.title.toLowerCase()));
        break;
    }

    notes.sort((a, b) => (b.isPinned ? 1 : 0).compareTo(a.isPinned ? 1 : 0));
    return notes;
  }

  int get totalNotesCount => _box.values.length;
  int get favoritesCount => _box.values.where((n) => n.isFavorite).length;
  int get pinnedCount => _box.values.where((n) => n.isPinned).length;
}
