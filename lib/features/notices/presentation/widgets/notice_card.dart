import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/app/theme/app_spacing.dart';
import 'package:notice_101/core/localization/locale_keys.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.isSaving,
    required this.onTap,
    required this.onSwipeToggleRead,
    required this.onAttachmentTap,
  });

  final Notice notice;
  final bool isExpanded;
  final bool isSaving;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggleRead;
  final ValueChanged<String> onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final textTheme = Theme.of(context).textTheme;
    final lang = context.locale.languageCode;
    final isUnread = !notice.isRead;

    final categoryLabel = switch (notice.category) {
      NoticeCategory.exams => LocaleKeys.categoryExams.tr(),
      NoticeCategory.classes => LocaleKeys.categoryClasses.tr(),
      NoticeCategory.general => LocaleKeys.categoryGeneral.tr(),
    };

    final categoryIcon = switch (notice.category) {
      NoticeCategory.exams => Icons.campaign_rounded,
      NoticeCategory.classes => Icons.videocam_rounded,
      NoticeCategory.general => Icons.article_rounded,
    };

    final swipeLabel = isUnread
        ? LocaleKeys.swipeMarkRead.tr()
        : LocaleKeys.swipeMarkUnread.tr();
    final swipeIcon = isUnread
        ? Icons.mark_email_read_outlined
        : Icons.mark_email_unread_outlined;

    return Padding(
      padding: EdgeInsets.only(bottom: tokens.spaceSm + 2),
      child: Dismissible(
        key: ValueKey('dismiss_${notice.id}'),
        direction: DismissDirection.endToStart,
        confirmDismiss: (_) async {
          onSwipeToggleRead();
          return false;
        },
        background: Container(
          alignment: Alignment.centerRight,
          padding: EdgeInsets.symmetric(horizontal: tokens.spaceLg),
          decoration: BoxDecoration(
            color: tokens.accentSoft,
            borderRadius: BorderRadius.circular(tokens.cardRadius),
            border: Border.all(color: tokens.accent.withValues(alpha: 0.35)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(swipeIcon, color: tokens.accent, size: 20),
              SizedBox(width: tokens.spaceSm),
              Text(
                swipeLabel,
                style: textTheme.labelLarge?.copyWith(
                  color: tokens.accent,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        child: Semantics(
          button: true,
          label:
              '${notice.localizedTitle(lang)}, ${isUnread ? LocaleKeys.readStatusUnread.tr() : LocaleKeys.readStatusRead.tr()}',
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              color: isUnread ? tokens.unreadCardBg : tokens.readCardBg,
              borderRadius: BorderRadius.circular(tokens.cardRadius),
              border: Border.all(
                color: isUnread ? tokens.unreadCardBorder : tokens.cardBorder,
                width: isUnread ? 1.3 : 1.0,
              ),
              boxShadow: isUnread
                  ? [
                      BoxShadow(
                        color: tokens.accent.withValues(alpha: 0.06),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
            child: Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(tokens.cardRadius),
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(tokens.cardRadius),
                child: Padding(
                  padding: EdgeInsets.all(tokens.spaceMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _CategoryIconBox(
                            icon: categoryIcon,
                            isUnread: isUnread,
                          ),
                          SizedBox(width: tokens.spaceMd),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  notice.localizedTitle(lang),
                                  style: textTheme.titleMedium?.copyWith(
                                    fontWeight: isUnread
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                    color: isUnread
                                        ? tokens.unreadText
                                        : tokens.readText,
                                    height: 1.25,
                                  ),
                                ),
                                SizedBox(height: tokens.spaceXs),
                                Text(
                                  '${notice.formattedTime(lang)} · $categoryLabel',
                                  style: textTheme.bodySmall?.copyWith(
                                    color: tokens.mutedText,
                                    fontWeight: isUnread
                                        ? FontWeight.w500
                                        : FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: tokens.spaceSm),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              if (isUnread)
                                _NewIndicatorPill(isSaving: isSaving),
                              SizedBox(height: tokens.spaceXs),
                              Icon(
                                isExpanded
                                    ? Icons.keyboard_arrow_up_rounded
                                    : Icons.keyboard_arrow_down_rounded,
                                size: 18,
                                color: tokens.mutedText,
                              ),
                            ],
                          ),
                        ],
                      ),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 240),
                        curve: Curves.easeOutCubic,
                        alignment: Alignment.topCenter,
                        child: isExpanded
                            ? Padding(
                                padding: EdgeInsets.only(
                                  top: tokens.spaceMd,
                                  left: 48 + tokens.spaceMd,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Divider(
                                      height: 1,
                                      color: tokens.cardBorder,
                                    ),
                                    SizedBox(height: tokens.spaceSm + 2),
                                    Text(
                                      notice.localizedBody(lang),
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: isUnread
                                            ? tokens.unreadText
                                            : tokens.readText,
                                        height: 1.5,
                                      ),
                                    ),
                                    if (notice.hasAttachment) ...[
                                      SizedBox(height: tokens.spaceSm + 2),
                                      _AttachmentChip(
                                        label:
                                            notice.localizedAttachmentLabel(
                                              lang,
                                            ) ??
                                            notice.attachmentUrl!,
                                        onTap: () => onAttachmentTap(
                                          notice.attachmentUrl!,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryIconBox extends StatelessWidget {
  const _CategoryIconBox({required this.icon, required this.isUnread});

  final IconData icon;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: isUnread ? tokens.unreadIconBg : tokens.readIconBg,
            borderRadius: BorderRadius.circular(tokens.iconBoxRadius),
          ),
          child: Icon(
            icon,
            size: 22,
            color: isUnread
                ? tokens.accent
                : tokens.mutedText.withValues(alpha: 0.55),
          ),
        ),
        if (isUnread)
          Positioned(
            top: -3,
            right: -3,
            child: Container(
              width: 11,
              height: 11,
              decoration: BoxDecoration(
                color: tokens.accent,
                shape: BoxShape.circle,
                border: Border.all(color: tokens.unreadCardBg, width: 2),
              ),
            ),
          ),
      ],
    );
  }
}

class _NewIndicatorPill extends StatelessWidget {
  const _NewIndicatorPill({required this.isSaving});

  final bool isSaving;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: tokens.spaceSm, vertical: 3),
      decoration: BoxDecoration(
        color: tokens.accentSoft,
        borderRadius: BorderRadius.circular(tokens.chipRadius),
        border: Border.all(color: tokens.accent.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.fiber_manual_record, size: 7, color: tokens.accent),
          SizedBox(width: tokens.spaceXs),
          Text(
            LocaleKeys.newBadge.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: tokens.accent,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (isSaving) ...[
            SizedBox(width: tokens.spaceXs),
            SizedBox(
              width: 9,
              height: 9,
              child: CircularProgressIndicator(
                strokeWidth: 1.5,
                color: tokens.accent,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(tokens.chipRadius),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: tokens.spaceSm + 4,
          vertical: tokens.spaceXs + 2,
        ),
        decoration: BoxDecoration(
          color: tokens.accentSoft,
          borderRadius: BorderRadius.circular(tokens.chipRadius),
          border: Border.all(color: tokens.accent.withValues(alpha: 0.35)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.link_rounded, size: 15, color: tokens.accent),
            SizedBox(width: tokens.spaceXs + 2),
            Flexible(
              child: Text(
                label,
                style: textTheme.labelMedium?.copyWith(
                  color: tokens.accent,
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: tokens.spaceXs),
            Icon(Icons.open_in_new_rounded, size: 13, color: tokens.accent),
          ],
        ),
      ),
    );
  }
}
