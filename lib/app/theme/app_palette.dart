import 'package:flutter/material.dart';

/// Color tokens aligned with the Notice 101 design direction:
/// `#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`.
abstract final class AppPalette {
  static const Color primary = Color(0xFF0891B2);
  static const Color primarySoft = Color(0xFFE6F6FA);
  static const Color ink = Color(0xFF0F2530);
  static const Color error = Color(0xFFE5484D);

  // Light surface and neutral tokens
  static const Color lightBackground = Color(0xFFF7FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightReadSurface = Color(0xFFF3F6F8);
  static const Color lightBorder = Color(0xFFE2EBF0);
  static const Color lightMutedText = Color(0xFF607480);
  static const Color lightSubtleIconBg = Color(0xFFEDF2F5);
  static const Color lightSkeletonBase = Color(0xFFE2E9EE);
  static const Color lightSkeletonHighlight = Color(0xFFF1F5F8);
  static const Color lightErrorSoft = Color(0xFFFDECEC);

  // Dark surface and neutral tokens derived from #0F2530
  static const Color darkBackground = Color(0xFF09171E);
  static const Color darkSurface = Color(0xFF0F2530);
  static const Color darkReadSurface = Color(0xFF0C1D26);
  static const Color darkBorder = Color(0xFF1D3A48);
  static const Color darkText = Color(0xFFF0F7FA);
  static const Color darkMutedText = Color(0xFF8CA6B3);
  static const Color darkPrimary = Color(0xFF22B8DA);
  static const Color darkPrimarySoft = Color(0xFF123947);
  static const Color darkSubtleIconBg = Color(0xFF142E3B);
  static const Color darkSkeletonBase = Color(0xFF17313E);
  static const Color darkSkeletonHighlight = Color(0xFF214252);
  static const Color darkError = Color(0xFFFF6B6F);
  static const Color darkErrorSoft = Color(0xFF3A1C20);

  // Semantic accents
  static const Color snackbarAction = Color(0xFFF59E0B);
}
