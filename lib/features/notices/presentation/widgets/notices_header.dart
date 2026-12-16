import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/app/theme/app_spacing.dart';
import 'package:notice_101/core/localization/locale_keys.dart';

class NoticesHeader extends StatelessWidget {
  const NoticesHeader({
    super.key,
    required this.unreadCount,
    required this.canMarkAllRead,
    required this.isMarkingAllRead,
    required this.onMarkAllRead,
    required this.onToggleLanguage,
    required this.onToggleTheme,
    required this.onOpenDebugControls,
  });

  final int unreadCount;
  final bool canMarkAllRead;
  final bool isMarkingAllRead;
  final VoidCallback onMarkAllRead;
  final VoidCallback onToggleLanguage;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenDebugControls;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isBangla = context.locale.languageCode == 'bn';

    return Padding(
      padding: EdgeInsets.fromLTRB(
        tokens.spaceLg,
        tokens.spaceMd,
        tokens.spaceMd,
        tokens.spaceSm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        LocaleKeys.noticesTitle.tr(),
                        style: textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: tokens.unreadText,
                          letterSpacing: -0.3,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: tokens.spaceSm),
                    _UnreadCountBadge(unreadCount: unreadCount),
                  ],
                ),
              ),
              TextButton(
                onPressed: canMarkAllRead && !isMarkingAllRead
                    ? onMarkAllRead
                    : null,
                style: TextButton.styleFrom(
                  foregroundColor: tokens.accent,
                  disabledForegroundColor: tokens.mutedText.withValues(
                    alpha: 0.45,
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: tokens.spaceSm,
                    vertical: tokens.spaceXs,
                  ),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  LocaleKeys.markAllRead.tr(),
                  style: textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: tokens.spaceXs),
          Row(
            children: [
              _CompactToolbarButton(
                icon: Icons.translate_rounded,
                label: isBangla
                    ? LocaleKeys.languageEn.tr()
                    : LocaleKeys.languageBn.tr(),
                tooltip: LocaleKeys.toggleLanguage.tr(),
                onTap: onToggleLanguage,
              ),
              SizedBox(width: tokens.spaceSm),
              _CompactToolbarButton(
                icon: isDark
                    ? Icons.light_mode_outlined
                    : Icons.dark_mode_outlined,
                label: isDark
                    ? LocaleKeys.themeLight.tr()
                    : LocaleKeys.themeDark.tr(),
                tooltip: LocaleKeys.toggleTheme.tr(),
                onTap: onToggleTheme,
              ),
              const Spacer(),
              IconButton(
                onPressed: onOpenDebugControls,
                tooltip: LocaleKeys.debugMenuTitle.tr(),
                icon: Icon(
                  Icons.tune_rounded,
                  size: 20,
                  color: tokens.mutedText,
                ),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _UnreadCountBadge extends StatelessWidget {
  const _UnreadCountBadge({required this.unreadCount});

  final int unreadCount;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final textTheme = Theme.of(context).textTheme;
    final hasUnread = unreadCount > 0;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: EdgeInsets.symmetric(
        horizontal: tokens.spaceSm,
        vertical: tokens.spaceXs,
      ),
      decoration: BoxDecoration(
        color: hasUnread ? tokens.accentSoft : tokens.readIconBg,
        borderRadius: BorderRadius.circular(tokens.chipRadius),
        border: Border.all(
          color: hasUnread
              ? tokens.accent.withValues(alpha: 0.35)
              : tokens.cardBorder,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hasUnread) ...[
            Icon(Icons.circle, size: 7, color: tokens.accent),
            SizedBox(width: tokens.spaceXs),
          ],
          Text(
            hasUnread
                ? LocaleKeys.unreadBadgeCount.tr(
                    namedArgs: {'count': '$unreadCount'},
                  )
                : LocaleKeys.allReadBadge.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: hasUnread ? tokens.accent : tokens.mutedText,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _CompactToolbarButton extends StatelessWidget {
  const _CompactToolbarButton({
    required this.icon,
    required this.label,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final textTheme = Theme.of(context).textTheme;

    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(tokens.chipRadius),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: tokens.spaceSm + 2,
            vertical: tokens.spaceXs + 1,
          ),
          decoration: BoxDecoration(
            color: tokens.unreadCardBg,
            borderRadius: BorderRadius.circular(tokens.chipRadius),
            border: Border.all(color: tokens.cardBorder),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15, color: tokens.accent),
              SizedBox(width: tokens.spaceXs),
              Text(
                label,
                style: textTheme.labelSmall?.copyWith(
                  color: tokens.unreadText,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
