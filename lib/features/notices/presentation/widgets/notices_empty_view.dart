import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/app/theme/app_spacing.dart';
import 'package:notice_101/core/localization/locale_keys.dart';

enum NoticeEmptyKind { all, unread, category }

class NoticesEmptyView extends StatelessWidget {
  const NoticesEmptyView({super.key, required this.kind});

  final NoticeEmptyKind kind;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final textTheme = Theme.of(context).textTheme;

    final (title, subtitle, icon) = switch (kind) {
      NoticeEmptyKind.all => (
        LocaleKeys.emptyAllTitle.tr(),
        LocaleKeys.emptyAllSubtitle.tr(),
        Icons.campaign_rounded,
      ),
      NoticeEmptyKind.unread => (
        LocaleKeys.emptyUnreadTitle.tr(),
        LocaleKeys.emptyUnreadSubtitle.tr(),
        Icons.done_all_rounded,
      ),
      NoticeEmptyKind.category => (
        LocaleKeys.emptyCategoryTitle.tr(),
        LocaleKeys.emptyCategorySubtitle.tr(),
        Icons.filter_list_off_rounded,
      ),
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(tokens.spaceXl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 84,
                      height: 84,
                      decoration: BoxDecoration(
                        color: tokens.accentSoft,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 36, color: tokens.accent),
                    ),
                    SizedBox(height: tokens.spaceLg),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: tokens.unreadText,
                      ),
                    ),
                    SizedBox(height: tokens.spaceSm),
                    Text(
                      subtitle,
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: tokens.mutedText,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
