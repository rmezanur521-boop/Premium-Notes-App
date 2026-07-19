import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Typography scale for the app.
/// IMPORTANT: These are now functions that take BuildContext, so text
/// color automatically adapts to Light/Dark theme — this fixes the
/// "dim/invisible heading text in Dark Mode" issue.
class AppTextStyles {
  AppTextStyles._();

  static bool _isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static Color primaryColor(BuildContext context) =>
      _isDark(context) ? AppColors.darkTextPrimary : AppColors.textPrimary;

  static Color secondaryColor(BuildContext context) =>
      _isDark(context) ? AppColors.darkTextSecondary : AppColors.textSecondary;

  static Color hintColor(BuildContext context) =>
      _isDark(context) ? AppColors.darkTextSecondary.withOpacity(0.65) : AppColors.textHint;

  static TextStyle heading1(BuildContext context) => TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        color: primaryColor(context),
        letterSpacing: -0.5,
      );

  static TextStyle heading2(BuildContext context) => TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: primaryColor(context),
      );

  static TextStyle cardTitle(BuildContext context) => TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: primaryColor(context),
      );

  static TextStyle bodyText(BuildContext context) => TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: secondaryColor(context),
        height: 1.4,
      );

  static TextStyle caption(BuildContext context) => TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: hintColor(context),
      );

  // Buttons are always on a solid primary-color background, so this
  // stays constant (white) regardless of theme.
  static const TextStyle buttonText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );
}