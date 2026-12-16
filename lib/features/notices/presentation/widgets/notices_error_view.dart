import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/app/theme/app_spacing.dart';
import 'package:notice_101/core/localization/locale_keys.dart';

class NoticesErrorView extends StatelessWidget {
  const NoticesErrorView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(tokens.spaceXl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                color: tokens.errorSoftBg,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.warning_amber_rounded,
                size: 38,
                color: tokens.errorColor,
              ),
            ),
            SizedBox(height: tokens.spaceLg),
            Text(
              LocaleKeys.errorLoadTitle.tr(),
              textAlign: TextAlign.center,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: tokens.unreadText,
              ),
            ),
            SizedBox(height: tokens.spaceSm),
            Text(
              LocaleKeys.errorLoadSubtitle.tr(),
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: tokens.mutedText,
                height: 1.45,
              ),
            ),
            SizedBox(height: tokens.spaceLg),
            FilledButton(
              onPressed: onRetry,
              style: FilledButton.styleFrom(
                backgroundColor: tokens.accent,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: tokens.spaceLg + 4,
                  vertical: tokens.spaceSm + 4,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(tokens.chipRadius),
                ),
              ),
              child: Text(
                LocaleKeys.retry.tr(),
                style: textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
