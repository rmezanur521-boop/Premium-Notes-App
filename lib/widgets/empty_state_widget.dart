import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_dimensions.dart';
import '../core/constants/app_strings.dart';
import '../core/constants/app_text_styles.dart';

class EmptyStateWidget extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final IconData icon;

  const EmptyStateWidget({
    super.key,
    this.title,
    this.subtitle,
    this.icon = Icons.sticky_note_2_outlined,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceXL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 42, color: AppColors.primary),
            ),
            const SizedBox(height: AppDimensions.spaceL),
            Text(
              title ?? AppStrings.emptyTitle,
              style: AppTextStyles.heading2(context),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.spaceS),
            Text(
              subtitle ?? AppStrings.emptySubtitle,
              style: AppTextStyles.bodyText(context),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
