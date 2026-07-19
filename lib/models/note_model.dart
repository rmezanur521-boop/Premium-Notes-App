import 'package:hive/hive.dart';

/// Data model representing a single note.
///
/// Extends [HiveObject] so each note keeps track of its own Hive key,
/// which makes updating (`save()`) and deleting (`delete()`) straightforward.
///
/// NOTE ON THE TYPE ADAPTER:
/// Normally with Hive you would run `build_runner` to generate a
/// `note_model.g.dart` file containing `NoteAdapter`. To keep this project
/// buildable immediately without any code-generation step, the adapter is
/// written by hand below (`NoteAdapter`) following the exact same pattern
/// that `hive_generator` would produce.
class Note extends HiveObject {
  String title;
  String description;
  DateTime createdDate;

  Note({
    required this.title,
    required this.description,
    required this.createdDate,
  });
}

/// Hand-written Hive TypeAdapter for [Note].
/// typeId must be unique across all Hive adapters registered in the app.
class NoteAdapter extends TypeAdapter<Note> {
  @override
  final int typeId = 0;

  @override
  Note read(BinaryReader reader) {
    final int numOfFields = reader.readByte();
    final Map<int, dynamic> fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Note(
      title: fields[0] as String,
      description: fields[1] as String,
      createdDate: fields[2] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, Note obj) {
    writer
      ..writeByte(3) // number of fields
      ..writeByte(0)
      ..write(obj.title)
      ..writeByte(1)
      ..write(obj.description)
      ..writeByte(2)
      ..write(obj.createdDate);
  }
}
