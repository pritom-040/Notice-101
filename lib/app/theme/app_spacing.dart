import 'package:flutter/material.dart';

/// Theme-level spacing, radius, and semantic color tokens for the notice board.
@immutable
class AppNoticeTheme extends ThemeExtension<AppNoticeTheme> {
  const AppNoticeTheme({
    required this.spaceXs,
    required this.spaceSm,
    required this.spaceMd,
    required this.spaceLg,
    required this.spaceXl,
    required this.cardRadius,
    required this.chipRadius,
    required this.iconBoxRadius,
    required this.unreadCardBg,
    required this.readCardBg,
    required this.cardBorder,
    required this.unreadCardBorder,
    required this.unreadIconBg,
    required this.readIconBg,
    required this.unreadText,
    required this.readText,
    required this.mutedText,
    required this.accent,
    required this.accentSoft,
    required this.errorColor,
    required this.errorSoftBg,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.snackbarBg,
    required this.snackbarFg,
    required this.snackbarAction,
  });

  final double spaceXs;
  final double spaceSm;
  final double spaceMd;
  final double spaceLg;
  final double spaceXl;
  final double cardRadius;
  final double chipRadius;
  final double iconBoxRadius;

  final Color unreadCardBg;
  final Color readCardBg;
  final Color cardBorder;
  final Color unreadCardBorder;
  final Color unreadIconBg;
  final Color readIconBg;
  final Color unreadText;
  final Color readText;
  final Color mutedText;
  final Color accent;
  final Color accentSoft;
  final Color errorColor;
  final Color errorSoftBg;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color snackbarBg;
  final Color snackbarFg;
  final Color snackbarAction;

  @override
  AppNoticeTheme copyWith({
    double? spaceXs,
    double? spaceSm,
    double? spaceMd,
    double? spaceLg,
    double? spaceXl,
    double? cardRadius,
    double? chipRadius,
    double? iconBoxRadius,
    Color? unreadCardBg,
    Color? readCardBg,
    Color? cardBorder,
    Color? unreadCardBorder,
    Color? unreadIconBg,
    Color? readIconBg,
    Color? unreadText,
    Color? readText,
    Color? mutedText,
    Color? accent,
    Color? accentSoft,
    Color? errorColor,
    Color? errorSoftBg,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? snackbarBg,
    Color? snackbarFg,
    Color? snackbarAction,
  }) {
    return AppNoticeTheme(
      spaceXs: spaceXs ?? this.spaceXs,
      spaceSm: spaceSm ?? this.spaceSm,
      spaceMd: spaceMd ?? this.spaceMd,
      spaceLg: spaceLg ?? this.spaceLg,
      spaceXl: spaceXl ?? this.spaceXl,
      cardRadius: cardRadius ?? this.cardRadius,
      chipRadius: chipRadius ?? this.chipRadius,
      iconBoxRadius: iconBoxRadius ?? this.iconBoxRadius,
      unreadCardBg: unreadCardBg ?? this.unreadCardBg,
      readCardBg: readCardBg ?? this.readCardBg,
      cardBorder: cardBorder ?? this.cardBorder,
      unreadCardBorder: unreadCardBorder ?? this.unreadCardBorder,
      unreadIconBg: unreadIconBg ?? this.unreadIconBg,
      readIconBg: readIconBg ?? this.readIconBg,
      unreadText: unreadText ?? this.unreadText,
      readText: readText ?? this.readText,
      mutedText: mutedText ?? this.mutedText,
      accent: accent ?? this.accent,
      accentSoft: accentSoft ?? this.accentSoft,
      errorColor: errorColor ?? this.errorColor,
      errorSoftBg: errorSoftBg ?? this.errorSoftBg,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      snackbarBg: snackbarBg ?? this.snackbarBg,
      snackbarFg: snackbarFg ?? this.snackbarFg,
      snackbarAction: snackbarAction ?? this.snackbarAction,
    );
  }

  @override
  AppNoticeTheme lerp(ThemeExtension<AppNoticeTheme>? other, double t) {
    if (other is! AppNoticeTheme) return this;
    return AppNoticeTheme(
      spaceXs: _lerpDouble(spaceXs, other.spaceXs, t),
      spaceSm: _lerpDouble(spaceSm, other.spaceSm, t),
      spaceMd: _lerpDouble(spaceMd, other.spaceMd, t),
      spaceLg: _lerpDouble(spaceLg, other.spaceLg, t),
      spaceXl: _lerpDouble(spaceXl, other.spaceXl, t),
      cardRadius: _lerpDouble(cardRadius, other.cardRadius, t),
      chipRadius: _lerpDouble(chipRadius, other.chipRadius, t),
      iconBoxRadius: _lerpDouble(iconBoxRadius, other.iconBoxRadius, t),
      unreadCardBg: Color.lerp(unreadCardBg, other.unreadCardBg, t)!,
      readCardBg: Color.lerp(readCardBg, other.readCardBg, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      unreadCardBorder: Color.lerp(
        unreadCardBorder,
        other.unreadCardBorder,
        t,
      )!,
      unreadIconBg: Color.lerp(unreadIconBg, other.unreadIconBg, t)!,
      readIconBg: Color.lerp(readIconBg, other.readIconBg, t)!,
      unreadText: Color.lerp(unreadText, other.unreadText, t)!,
      readText: Color.lerp(readText, other.readText, t)!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      errorColor: Color.lerp(errorColor, other.errorColor, t)!,
      errorSoftBg: Color.lerp(errorSoftBg, other.errorSoftBg, t)!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
      snackbarBg: Color.lerp(snackbarBg, other.snackbarBg, t)!,
      snackbarFg: Color.lerp(snackbarFg, other.snackbarFg, t)!,
      snackbarAction: Color.lerp(snackbarAction, other.snackbarAction, t)!,
    );
  }

  static double _lerpDouble(double a, double b, double t) => a + (b - a) * t;
}

extension AppNoticeThemeX on BuildContext {
  AppNoticeTheme get noticeTheme => Theme.of(this).extension<AppNoticeTheme>()!;
}
