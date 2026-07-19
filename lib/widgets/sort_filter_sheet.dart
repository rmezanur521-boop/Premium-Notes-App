import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_dimensions.dart';
import '../core/constants/app_text_styles.dart';
import '../core/enums/note_enums.dart';

/// Bottom sheet letting the user pick a sort order and a filter,
/// returned to the caller as {'sort': SortType, 'filter': FilterType}.
class SortFilterSheet extends StatefulWidget {
  final SortType currentSort;
  final FilterType currentFilter;

  const SortFilterSheet({
    super.key,
    required this.currentSort,
    required this.currentFilter,
  });

  @override
  State<SortFilterSheet> createState() => _SortFilterSheetState();
}

class _SortFilterSheetState extends State<SortFilterSheet> {
  late SortType _sort;
  late FilterType _filter;

  @override
  void initState() {
    super.initState();
    _sort = widget.currentSort;
    _filter = widget.currentFilter;
  }

  static const Map<SortType, String> _sortLabels = {
    SortType.newestFirst: 'Newest First',
    SortType.oldestFirst: 'Oldest First',
    SortType.titleAZ: 'Title A-Z',
    SortType.titleZA: 'Title Z-A',
  };

  static const Map<FilterType, String> _filterLabels = {
    FilterType.all: 'All Notes',
    FilterType.favorites: 'Favorite Notes',
    FilterType.pinned: 'Pinned Notes',
  };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? AppColors.darkSurface : AppColors.surface;
    final chipUnselectedTextColor = AppTextStyles.secondaryColor(context);

    return Container(
      padding: EdgeInsets.only(
        left: AppDimensions.screenPadding,
        right: AppDimensions.screenPadding,
        top: AppDimensions.spaceL,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppDimensions.spaceL,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.textHint.withOpacity(0.4),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.spaceL),
          Text('Filter', style: AppTextStyles.heading2(context)),
          const SizedBox(height: AppDimensions.spaceM),
          Wrap(
            spacing: AppDimensions.spaceS,
            runSpacing: AppDimensions.spaceS,
            children: FilterType.values.map((f) {
              final selected = _filter == f;
              return ChoiceChip(
                label: Text(_filterLabels[f]!),
                selected: selected,
                onSelected: (_) => setState(() => _filter = f),
                selectedColor: AppColors.primary,
                labelStyle: TextStyle(
                  color: selected ? Colors.white : chipUnselectedTextColor,
                  fontWeight: FontWeight.w600,
                ),
                backgroundColor: isDark
                    ? AppColors.darkBackground
                    : AppColors.background,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.chipRadius),
                  side: BorderSide.none,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: AppDimensions.spaceL),
          Text('Sort By', style: AppTextStyles.heading2(context)),
          const SizedBox(height: AppDimensions.spaceM),
          Wrap(
            spacing: AppDimensions.spaceS,
            runSpacing: AppDimensions.spaceS,
            children: SortType.values.map((s) {
              final selected = _sort == s;
              return ChoiceChip(
                label: Text(_sortLabels[s]!),
                selected: selected,
                onSelected: (_) => setState(() => _sort = s),
                selectedColor: AppColors.primary,
                labelStyle: TextStyle(
                  color: selected ? Colors.white : chipUnselectedTextColor,
                  fontWeight: FontWeight.w600,
                ),
                backgroundColor: isDark
                    ? AppColors.darkBackground
                    : AppColors.background,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.chipRadius),
                  side: BorderSide.none,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: AppDimensions.spaceL),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop({'sort': _sort, 'filter': _filter});
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
              ),
            ),
            child: const Text('Apply'),
          ),
        ],
      ),
    );
  }
}
