import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../models/note_model.dart';
import '../../services/note_service.dart';
import '../../widgets/confirm_delete_dialog.dart';
import 'edit_note_screen.dart';
import 'package:share_plus/share_plus.dart';

/// Full-screen read view of a single note: full text, both timestamps,
/// and Edit / Delete / Share actions.
class NoteDetailScreen extends StatefulWidget {
  final Note note;
  const NoteDetailScreen({super.key, required this.note});

  @override
  State<NoteDetailScreen> createState() => _NoteDetailScreenState();
}

class _NoteDetailScreenState extends State<NoteDetailScreen> {
  String _fmt(DateTime date) => DateFormat('dd MMM yyyy, hh:mm a').format(date);

  Future<void> _goToEdit() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => EditNoteScreen(note: widget.note)),
    );
    setState(() {});
  }

  Future<void> _delete() async {
    final confirmed = await showConfirmDeleteDialog(context, widget.note.title);
    if (confirmed == true) {
      await NoteService.instance.deleteNote(widget.note);
      if (!mounted) return;
      Navigator.of(context).pop();
    }
  }

  Future<void> _share() async {
    final note = widget.note;
    final shareText = '${note.title}\n\n${note.description}';

    await Share.share(shareText, subject: note.title);
  }

  @override
  Widget build(BuildContext context) {
    final note = widget.note;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.detailTitle),
        actions: [
          IconButton(onPressed: _share, icon: const Icon(Icons.share_outlined)),
          IconButton(
            onPressed: _goToEdit,
            icon: const Icon(Icons.edit_outlined),
          ),
          IconButton(
            onPressed: _delete,
            icon: const Icon(Icons.delete_outline_rounded),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (note.isPinned)
                  const Padding(
                    padding: EdgeInsets.only(right: 8),
                    child: Icon(
                      Icons.push_pin_rounded,
                      color: AppColors.pinned,
                      size: 20,
                    ),
                  ),
                if (note.isFavorite)
                  const Icon(
                    Icons.favorite_rounded,
                    color: AppColors.favorite,
                    size: 20,
                  ),
              ],
            ),
            const SizedBox(height: AppDimensions.spaceS),
            Text(note.title, style: AppTextStyles.heading1(context)),
            const SizedBox(height: AppDimensions.spaceM),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppDimensions.cardPadding),
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
              ),
              child: Text(
                note.description.isEmpty ? 'No description' : note.description,
                style: AppTextStyles.bodyText(
                  context,
                ).copyWith(fontSize: 15, height: 1.6),
              ),
            ),
            const SizedBox(height: AppDimensions.spaceL),
            _InfoRow(
              label: AppStrings.createdLabel,
              value: _fmt(note.createdDate),
            ),
            const SizedBox(height: AppDimensions.spaceS),
            _InfoRow(
              label: AppStrings.updatedLabel,
              value: _fmt(note.lastUpdatedDate),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.access_time_rounded,
          size: 16,
          color: AppTextStyles.hintColor(context),
        ),
        const SizedBox(width: 8),
        Text('$label: ', style: AppTextStyles.caption(context)),
        Text(
          value,
          style: AppTextStyles.caption(
            context,
          ).copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
