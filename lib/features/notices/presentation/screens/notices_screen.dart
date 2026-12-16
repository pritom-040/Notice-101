import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/app/theme/app_spacing.dart';
import 'package:notice_101/app/theme/theme_mode_provider.dart';
import 'package:notice_101/core/localization/locale_keys.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_controller.dart';
import 'package:notice_101/features/notices/presentation/widgets/debug_controls_sheet.dart';
import 'package:notice_101/features/notices/presentation/widgets/filter_chips_bar.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_empty_view.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_error_view.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_header.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_skeleton_list.dart';
import 'package:url_launcher/url_launcher.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = context.noticeTheme;
    final asyncState = ref.watch(noticesControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);

    ref.listen<AsyncValue<NoticesBoardState>>(noticesControllerProvider, (
      previous,
      next,
    ) {
      final prevEventId = previous?.value?.feedbackEvent?.id;
      final event = next.value?.feedbackEvent;
      if (event == null || event.id == prevEventId) return;
      _handleFeedbackEvent(context, controller, event);
    });

    final boardState = asyncState.value;
    final hasLoadedNotices =
        boardState != null && boardState.notices.isNotEmpty;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                NoticesHeader(
                  unreadCount: boardState?.unreadCount ?? 0,
                  canMarkAllRead:
                      hasLoadedNotices && (boardState.unreadCount > 0),
                  isMarkingAllRead: boardState?.isMarkingAllRead ?? false,
                  onMarkAllRead: controller.markAllAsRead,
                  onToggleLanguage: () {
                    final nextLocale = context.locale.languageCode == 'bn'
                        ? const Locale('en')
                        : const Locale('bn');
                    context.setLocale(nextLocale);
                  },
                  onToggleTheme: () {
                    ref
                        .read(appThemeModeProvider.notifier)
                        .toggle(Theme.of(context).brightness);
                  },
                  onOpenDebugControls: () {
                    showModalBottomSheet<void>(
                      context: context,
                      showDragHandle: false,
                      builder: (_) => const DebugControlsSheet(),
                    );
                  },
                ),
                if (hasLoadedNotices)
                  FilterChipsBar(
                    readFilter: boardState.readFilter,
                    categoryFilter: boardState.categoryFilter,
                    unreadCount: boardState.unreadCount,
                    onSelectAll: controller.selectAllFilters,
                    onToggleUnread: controller.toggleUnreadFilter,
                    onToggleCategory: controller.toggleCategoryFilter,
                  ),
                SizedBox(height: tokens.spaceXs),
                Expanded(
                  child: asyncState.when(
                    loading: () => const NoticesSkeletonList(),
                    error: (_, _) => NoticesErrorView(
                      onRetry: () => controller.refresh(showSkeleton: true),
                    ),
                    data: (data) {
                      final visible = data.filteredNotices;
                      if (data.notices.isEmpty) {
                        return RefreshIndicator(
                          color: tokens.accent,
                          onRefresh: () => controller.refresh(),
                          child: const NoticesEmptyView(
                            kind: NoticeEmptyKind.all,
                          ),
                        );
                      }

                      if (visible.isEmpty) {
                        final emptyKind =
                            data.readFilter == NoticeReadFilter.unread
                            ? NoticeEmptyKind.unread
                            : NoticeEmptyKind.category;
                        return RefreshIndicator(
                          color: tokens.accent,
                          onRefresh: () => controller.refresh(),
                          child: NoticesEmptyView(kind: emptyKind),
                        );
                      }

                      return RefreshIndicator(
                        color: tokens.accent,
                        onRefresh: () => controller.refresh(),
                        child: ListView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: EdgeInsets.fromLTRB(
                            tokens.spaceLg,
                            tokens.spaceSm,
                            tokens.spaceLg,
                            tokens.spaceXl,
                          ),
                          itemCount: visible.length,
                          itemBuilder: (context, index) {
                            final notice = visible[index];
                            return NoticeCard(
                              notice: notice,
                              isExpanded: data.expandedIds.contains(notice.id),
                              isSaving: data.savingIds.contains(notice.id),
                              onTap: () => controller.onNoticeTapped(notice.id),
                              onSwipeToggleRead: () =>
                                  controller.toggleReadBySwipe(notice.id),
                              onAttachmentTap: (url) =>
                                  _openAttachment(context, url),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _handleFeedbackEvent(
    BuildContext context,
    NoticesController controller,
    NoticeFeedbackEvent event,
  ) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();

    final SnackBar snackBar = switch (event.kind) {
      NoticeFeedbackKind.saveReadFailed => SnackBar(
        content: Text(LocaleKeys.saveFailedRead.tr()),
        action: event.noticeId == null
            ? null
            : SnackBarAction(
                label: LocaleKeys.retryCaps.tr(),
                onPressed: () => controller.retryMarkAsRead(event.noticeId!),
              ),
      ),
      NoticeFeedbackKind.saveUnreadFailed => SnackBar(
        content: Text(LocaleKeys.saveFailedUnread.tr()),
        action: event.noticeId == null
            ? null
            : SnackBarAction(
                label: LocaleKeys.retryCaps.tr(),
                onPressed: () => controller.undoSwipeChange(
                  event.noticeId!,
                  revertToRead: false,
                ),
              ),
      ),
      NoticeFeedbackKind.saveReadAllFailed => SnackBar(
        content: Text(LocaleKeys.saveFailedReadAll.tr()),
        action: SnackBarAction(
          label: LocaleKeys.retryCaps.tr(),
          onPressed: controller.markAllAsRead,
        ),
      ),
      NoticeFeedbackKind.swipedRead => SnackBar(
        content: Text(LocaleKeys.markedReadUndo.tr()),
        action: event.noticeId == null
            ? null
            : SnackBarAction(
                label: LocaleKeys.undoCaps.tr(),
                onPressed: () => controller.undoSwipeChange(
                  event.noticeId!,
                  revertToRead: false,
                ),
              ),
      ),
      NoticeFeedbackKind.swipedUnread => SnackBar(
        content: Text(LocaleKeys.markedUnreadUndo.tr()),
        action: event.noticeId == null
            ? null
            : SnackBarAction(
                label: LocaleKeys.undoCaps.tr(),
                onPressed: () => controller.undoSwipeChange(
                  event.noticeId!,
                  revertToRead: true,
                ),
              ),
      ),
      NoticeFeedbackKind.markedAllRead => SnackBar(
        content: Text(LocaleKeys.markedAllReadSuccess.tr()),
      ),
    };

    messenger.showSnackBar(snackBar);
  }

  Future<void> _openAttachment(BuildContext context, String rawUrl) async {
    final uri = Uri.tryParse(rawUrl);
    var launched = false;
    if (uri != null) {
      try {
        if (await canLaunchUrl(uri)) {
          launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      } catch (_) {
        launched = false;
      }
    }

    if (!context.mounted) return;
    if (!launched) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              LocaleKeys.attachmentOpenedPreview.tr(namedArgs: {'url': rawUrl}),
            ),
          ),
        );
    }
  }
}
