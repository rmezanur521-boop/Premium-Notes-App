import 'package:hive/hive.dart';

/// Data model representing a single note.
/// typeId stays 0 to remain compatible with any existing Hive box data.
class Note extends HiveObject {
  String title;
  String description;
  DateTime createdDate;
  DateTime lastUpdatedDate;
  bool isPinned;
  bool isFavorite;

  Note({
    required this.title,
    required this.description,
    required this.createdDate,
    DateTime? lastUpdatedDate,
    this.isPinned = false,
    this.isFavorite = false,
  }) : lastUpdatedDate = lastUpdatedDate ?? createdDate;
}

/// Hand-written Hive TypeAdapter for [Note].
/// New fields (3, 4, 5) are read defensively so notes saved by the
/// OLD version of the app (which only had fields 0-2) keep working
/// without crashing — missing fields simply fall back to safe defaults.
class NoteAdapter extends TypeAdapter<Note> {
  @override
  final int typeId = 0;

  @override
  Note read(BinaryReader reader) {
    final int numOfFields = reader.readByte();
    final Map<int, dynamic> fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };

    final DateTime createdDate = fields[2] as DateTime;

    return Note(
      title: fields[0] as String,
      description: fields[1] as String,
      createdDate: createdDate,
      lastUpdatedDate: fields[3] as DateTime? ?? createdDate,
      isPinned: fields[4] as bool? ?? false,
      isFavorite: fields[5] as bool? ?? false,
    );
  }

  @override
  void write(BinaryWriter writer, Note obj) {
    writer
      ..writeByte(6) // number of fields
      ..writeByte(0)
      ..write(obj.title)
      ..writeByte(1)
      ..write(obj.description)
      ..writeByte(2)
      ..write(obj.createdDate)
      ..writeByte(3)
      ..write(obj.lastUpdatedDate)
      ..writeByte(4)
      ..write(obj.isPinned)
      ..writeByte(5)
      ..write(obj.isFavorite);
  }
}
