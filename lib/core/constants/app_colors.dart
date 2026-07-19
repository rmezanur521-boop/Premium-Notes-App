import 'package:flutter/material.dart';

/// Central color palette for the app.
/// Keeping every color here makes the whole app's theme easy to tune.
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF6C5CE7);
  static const Color primaryDark = Color(0xFF4834D4);
  static const Color secondary = Color(0xFFFF7675);
  static const Color accent = Color(0xFFFDCB6E);

  static const Color background = Color(0xFFF7F7FC);
  static const Color surface = Colors.white;
  static const Color cardShadow = Color(0x1A6C5CE7);
  
   // Card shadow — adaptive for light/dark
  static const Color cardShadowLight = Color(0x1F6C5CE7);
  static const Color cardShadowDark = Color(0x80000000);

  static const Color textPrimary = Color(0xFF2D3436);
  static const Color textSecondary = Color(0xFF636E72);
  static const Color textHint = Color(0xFFB2BEC3);

  static const Color pinned = Color(0xFFFDCB6E);
  static const Color favorite = Color(0xFFFF7675);
  static const Color success = Color(0xFF00B894);
  static const Color danger = Color(0xFFD63031);

  // Dark theme
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkTextPrimary = Color(0xFFECECEC);
  static const Color darkTextSecondary = Color(0xFFA0A0A0);
}
