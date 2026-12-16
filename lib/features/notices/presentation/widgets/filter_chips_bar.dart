import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/app/theme/app_spacing.dart';
import 'package:notice_101/core/localization/locale_keys.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';

class FilterChipsBar extends StatelessWidget {
  const FilterChipsBar({
    super.key,
    required this.readFilter,
    required this.categoryFilter,
    required this.unreadCount,
    required this.onSelectAll,
    required this.onToggleUnread,
    required this.onToggleCategory,
  });

  final NoticeReadFilter readFilter;
  final NoticeCategoryFilter categoryFilter;
  final int unreadCount;
  final VoidCallback onSelectAll;
  final VoidCallback onToggleUnread;
  final ValueChanged<NoticeCategoryFilter> onToggleCategory;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final isAllSelected =
        readFilter == NoticeReadFilter.all &&
        categoryFilter == NoticeCategoryFilter.all;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: tokens.spaceLg,
        vertical: tokens.spaceXs,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Wrap(
          spacing: tokens.spaceSm,
          runSpacing: tokens.spaceSm,
          children: [
            _FilterPill(
              label: LocaleKeys.filterAll.tr(),
              selected: isAllSelected,
              onTap: onSelectAll,
            ),
            _FilterPill(
              label: unreadCount > 0
                  ? '${LocaleKeys.filterUnread.tr()} ($unreadCount)'
                  : LocaleKeys.filterUnread.tr(),
              selected: readFilter == NoticeReadFilter.unread,
              onTap: onToggleUnread,
            ),
            _FilterPill(
              label: LocaleKeys.categoryExams.tr(),
              selected: categoryFilter == NoticeCategoryFilter.exams,
              onTap: () => onToggleCategory(NoticeCategoryFilter.exams),
            ),
            _FilterPill(
              label: LocaleKeys.categoryClasses.tr(),
              selected: categoryFilter == NoticeCategoryFilter.classes,
              onTap: () => onToggleCategory(NoticeCategoryFilter.classes),
            ),
            _FilterPill(
              label: LocaleKeys.categoryGeneral.tr(),
              selected: categoryFilter == NoticeCategoryFilter.general,
              onTap: () => onToggleCategory(NoticeCategoryFilter.general),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: selected ? tokens.accent : tokens.unreadCardBg,
      borderRadius: BorderRadius.circular(tokens.chipRadius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(tokens.chipRadius),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: EdgeInsets.symmetric(
            horizontal: tokens.spaceMd,
            vertical: tokens.spaceSm - 1,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(tokens.chipRadius),
            border: Border.all(
              color: selected ? tokens.accent : tokens.cardBorder,
            ),
          ),
          child: Text(
            label,
            style: textTheme.labelMedium?.copyWith(
              color: selected ? Colors.white : tokens.unreadText,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
