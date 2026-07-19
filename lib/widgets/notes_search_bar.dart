import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_dimensions.dart';
import '../core/constants/app_strings.dart';

class NotesSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onFilterTap;
  final bool isFilterActive;

  const NotesSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onFilterTap,
    this.isFilterActive = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fillColor = isDark ? AppColors.darkSurface : AppColors.surface;
    final shadowColor =
        isDark ? AppColors.cardShadowDark : AppColors.cardShadowLight;
    const pillRadius = BorderRadius.all(Radius.circular(100));

    return Row(
      children: [
        Expanded(
          child: Container(
            clipBehavior: Clip.antiAlias, // <-- এই লাইনটা যোগ করা হয়েছে
            decoration: BoxDecoration(
              color: fillColor,
              borderRadius: pillRadius,
              border: isDark
                  ? Border.all(color: Colors.white.withOpacity(0.06))
                  : null,
              boxShadow: [
                BoxShadow(
                    color: shadowColor,
                    blurRadius: 14,
                    offset: const Offset(0, 5)),
              ],
            ),
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              style: TextStyle(
                  color: isDark
                      ? AppColors.darkTextPrimary
                      : AppColors.textPrimary),
              decoration: InputDecoration(
                hintText: AppStrings.searchHint,
                hintStyle: TextStyle(
                  color:
                      isDark ? AppColors.darkTextSecondary : AppColors.textHint,
                ),
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.textSecondary,
                ),
                filled: true,
                fillColor: fillColor,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ),
        const SizedBox(width: AppDimensions.spaceS),
        Container(
          clipBehavior: Clip.antiAlias, // <-- এই লাইনটাও যোগ করা হয়েছে
          decoration: BoxDecoration(
            color: isFilterActive ? AppColors.primary : fillColor,
            borderRadius: pillRadius,
            border: (!isFilterActive && isDark)
                ? Border.all(color: Colors.white.withOpacity(0.06))
                : null,
            boxShadow: [
              BoxShadow(
                  color: shadowColor,
                  blurRadius: 14,
                  offset: const Offset(0, 5)),
            ],
          ),
          child: IconButton(
            onPressed: onFilterTap,
            icon: Icon(
              Icons.tune_rounded,
              color: isFilterActive
                  ? Colors.white
                  : (isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.textSecondary),
            ),
          ),
        ),
      ],
    );
  }
}
