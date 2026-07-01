import 'package:flutter/material.dart';

/// Brand-fixed colors (same across light & dark).
class BrandColors {
  static const primary = Color(0xFF0C9084); // FieldTrack teal
  static const primaryDark = Color(0xFF0A7A70); // pressed/hover
  static const accentMint = Color(0xFF2AD2BA); // radar ping / highlight
}

/// Light theme palette.
class LightColors {
  static const background = Color(0xFFF4F5F7);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceAlt = Color(0xFFF1F5F9); // input fill, subtle panels
  static const textPrimary = Color(0xFF0F172A);
  // static const textSecondary = Color(0xFF64748B);
  static const textSecondary = Color(0xFF98A2B2);
  static const border = Color(0xFFE2E8F0);
  static const success = Color(0xFF0C9084);
  static const warning = Color(0xFFD9920A);
  static const error = Color(0xFFE11D48);
  static const divider = Color(0xffEFF2F5);
}

/// Dark theme palette.
class DarkColors {
  static const background = Color(0xFF0C1420);
  static const surface = Color(0xFF1C2838);
  static const surfaceAlt = Color(0xFF162130);
  static const textPrimary = Color(0xFFF8FAFC);
  // static const textSecondary = Color(0xFF94A3B8);
  static const textSecondary = Color(0xFF5E6B7E);
  static const border = Color(0xFF2A3A4F);
  static const success = Color(0xFF2AD2BA);
  static const warning = Color(0xFFE0A93B);
  static const error = Color(0xFFFB7185);
  static const divider = Color(0xff283446);
}
