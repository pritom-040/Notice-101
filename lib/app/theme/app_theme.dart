import 'package:flutter/material.dart';
import 'package:notice_101/app/theme/app_palette.dart';
import 'package:notice_101/app/theme/app_spacing.dart';

abstract final class AppTheme {
  static const _lightTokens = AppNoticeTheme(
    spaceXs: 4,
    spaceSm: 8,
    spaceMd: 14,
    spaceLg: 20,
    spaceXl: 28,
    cardRadius: 16,
    chipRadius: 999,
    iconBoxRadius: 12,
    unreadCardBg: AppPalette.lightSurface,
    readCardBg: AppPalette.lightReadSurface,
    cardBorder: AppPalette.lightBorder,
    unreadCardBorder: Color(0xFFB7E4EE),
    unreadIconBg: AppPalette.primarySoft,
    readIconBg: AppPalette.lightSubtleIconBg,
    unreadText: AppPalette.ink,
    readText: Color(0xFF536975),
    mutedText: AppPalette.lightMutedText,
    accent: AppPalette.primary,
    accentSoft: AppPalette.primarySoft,
    errorColor: AppPalette.error,
    errorSoftBg: AppPalette.lightErrorSoft,
    skeletonBase: AppPalette.lightSkeletonBase,
    skeletonHighlight: AppPalette.lightSkeletonHighlight,
    snackbarBg: AppPalette.ink,
    snackbarFg: Colors.white,
    snackbarAction: AppPalette.snackbarAction,
  );

  static const _darkTokens = AppNoticeTheme(
    spaceXs: 4,
    spaceSm: 8,
    spaceMd: 14,
    spaceLg: 20,
    spaceXl: 28,
    cardRadius: 16,
    chipRadius: 999,
    iconBoxRadius: 12,
    unreadCardBg: AppPalette.darkSurface,
    readCardBg: AppPalette.darkReadSurface,
    cardBorder: AppPalette.darkBorder,
    unreadCardBorder: Color(0xFF1F5A6E),
    unreadIconBg: AppPalette.darkPrimarySoft,
    readIconBg: AppPalette.darkSubtleIconBg,
    unreadText: AppPalette.darkText,
    readText: Color(0xFF8CA6B3),
    mutedText: AppPalette.darkMutedText,
    accent: AppPalette.darkPrimary,
    accentSoft: AppPalette.darkPrimarySoft,
    errorColor: AppPalette.darkError,
    errorSoftBg: AppPalette.darkErrorSoft,
    skeletonBase: AppPalette.darkSkeletonBase,
    skeletonHighlight: AppPalette.darkSkeletonHighlight,
    snackbarBg: Color(0xFF1A3846),
    snackbarFg: AppPalette.darkText,
    snackbarAction: AppPalette.snackbarAction,
  );

  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppPalette.primary,
      brightness: Brightness.light,
      primary: AppPalette.primary,
      onPrimary: Colors.white,
      secondary: AppPalette.primarySoft,
      onSecondary: AppPalette.ink,
      error: AppPalette.error,
      onError: Colors.white,
      surface: AppPalette.lightSurface,
      onSurface: AppPalette.ink,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppPalette.lightBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppPalette.lightBackground,
        foregroundColor: AppPalette.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: _lightTokens.snackbarBg,
        contentTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: _lightTokens.snackbarAction,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      extensions: const [_lightTokens],
    );
  }

  static ThemeData dark() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppPalette.darkPrimary,
      brightness: Brightness.dark,
      primary: AppPalette.darkPrimary,
      onPrimary: AppPalette.ink,
      secondary: AppPalette.darkPrimarySoft,
      onSecondary: AppPalette.darkText,
      error: AppPalette.darkError,
      onError: Colors.white,
      surface: AppPalette.darkSurface,
      onSurface: AppPalette.darkText,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppPalette.darkBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppPalette.darkBackground,
        foregroundColor: AppPalette.darkText,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: _darkTokens.snackbarBg,
        contentTextStyle: const TextStyle(
          color: AppPalette.darkText,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: _darkTokens.snackbarAction,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      extensions: const [_darkTokens],
    );
  }
}
