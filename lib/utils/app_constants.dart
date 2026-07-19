/// Centralized constants used across the Simple Notes App.
/// Keeping these values in one place makes the app easier to maintain.
class AppConstants {
  AppConstants._(); // Prevents instantiation.

  // Hive
  static const String notesBoxName = 'notes_box';

  // Strings
  static const String appTitle = 'Simple Notes App';
  static const String homeTitle = 'My Notes';
  static const String addNoteTitle = 'Add Note';
  static const String editNoteTitle = 'Edit Note';
  static const String emptyNotesMessage =
      'No notes yet.\nTap the + button to create your first note.';
  static const String titleHint = 'Title';
  static const String descriptionHint = 'Description';
  static const String saveButtonLabel = 'Save';
  static const String updateButtonLabel = 'Update';
  static const String titleRequiredMessage = 'Please enter a title';

  // UI spacing
  static const double screenPadding = 16.0;
  static const double cardPadding = 12.0;
  static const double fieldSpacing = 16.0;
  static const double cardBorderRadius = 12.0;

  // Date format
  static const String dateFormatPattern = 'dd MMM yyyy, hh:mm a';
}
