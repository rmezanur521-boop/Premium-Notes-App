import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_dimensions.dart';
import '../core/constants/app_text_styles.dart';
import '../models/note_model.dart';

class NoteCard extends StatelessWidget {
  final Note note;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onTogglePin;
  final VoidCallback onToggleFavorite;

  const NoteCard({
    super.key,
    required this.note,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
    required this.onTogglePin,
    required this.onToggleFavorite,
  });

  String get _shortDescription {
    const int maxChars = 90;
    if (note.description.length <= maxChars) return note.description;
    return '${note.description.substring(0, maxChars)}...';
  }

  String get _formattedDate =>
      DateFormat('dd MMM yyyy').format(note.createdDate);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? AppColors.darkSurface : AppColors.surface;
    final shadowColor = isDark
        ? AppColors.cardShadowDark
        : AppColors.cardShadowLight;

    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.spaceM),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
        // Subtle border in dark mode gives the card a defined edge so it
        // doesn't visually merge into the background.
        border: isDark
            ? Border.all(color: Colors.white.withOpacity(0.07))
            : null,
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            blurRadius: 20,
            spreadRadius: isDark ? 0 : -2,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.cardPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (note.isPinned) ...[
                      const Icon(
                        Icons.push_pin_rounded,
                        size: 16,
                        color: AppColors.pinned,
                      ),
                      const SizedBox(width: 6),
                    ],
                    Expanded(
                      child: Text(
                        note.title,
                        style: AppTextStyles.cardTitle(context),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      onPressed: onToggleFavorite,
                      icon: Icon(
                        note.isFavorite
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        size: AppDimensions.iconS,
                        color: note.isFavorite
                            ? AppColors.favorite
                            : AppTextStyles.hintColor(context),
                      ),
                    ),
                    PopupMenuButton<String>(
                      icon: Icon(
                        Icons.more_vert_rounded,
                        color: AppTextStyles.hintColor(context),
                      ),
                      onSelected: (value) {
                        if (value == 'edit') onEdit();
                        if (value == 'delete') onDelete();
                        if (value == 'pin') onTogglePin();
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppDimensions.inputRadius,
                        ),
                      ),
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: 'pin',
                          child: Text(note.isPinned ? 'Unpin' : 'Pin'),
                        ),
                        const PopupMenuItem(value: 'edit', child: Text('Edit')),
                        const PopupMenuItem(
                          value: 'delete',
                          child: Text('Delete'),
                        ),
                      ],
                    ),
                  ],
                ),
                if (note.description.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    _shortDescription,
                    style: AppTextStyles.bodyText(context),
                  ),
                ],
                const SizedBox(height: AppDimensions.spaceS),
                Row(
                  children: [
                    Icon(
                      Icons.access_time_rounded,
                      size: 13,
                      color: AppTextStyles.hintColor(context),
                    ),
                    const SizedBox(width: 4),
                    Text(_formattedDate, style: AppTextStyles.caption(context)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
