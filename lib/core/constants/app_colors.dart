import 'package:flutter/material.dart';

/// Warna standar aplikasi.
class AppColors {
  AppColors._();

  // Primary - Blue
  static const Color primary = Color(0xFF1565C0);
  static const Color primaryLight = Color(0xFF5E92F3);
  static const Color primaryDark = Color(0xFF003C8F);

  // Secondary - Teal (untuk accent)
  static const Color secondary = Color(0xFF00897B);
  static const Color secondaryLight = Color(0xFF4EBAAA);
  static const Color secondaryDark = Color(0xFF005B4F);

  // Neutral
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color divider = Color(0xFFE0E0E0);
  static const Color dividerDark = Color(0xFF404040);

  // Text
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFFBDBDBD);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Status
  static const Color success = Color(0xFF2E7D32);
  static const Color successLight = Color(0xFF66BB6A);
  static const Color warning = Color(0xFFF57F17);
  static const Color warningLight = Color(0xFFFDD835);
  static const Color error = Color(0xFFB71C1C);
  static const Color errorLight = Color(0xFFEF5350);
  static const Color info = Color(0xFF0277BD);
  static const Color infoLight = Color(0xFF29B6F6);

  // CCTV Specific
  static const Color cctvOnline = Color(0xFF2E7D32);
  static const Color cctvOffline = Color(0xFFB71C1C);
  static const Color cctvAlert = Color(0xFFF57F17);
  static const Color cctvNoSignal = Color(0xFF757575);

  // Dark theme colors
  static const Color dark = Color(0xFF121212);
  static const Color cardBackground = Color(0xFF1E1E1E);
}
