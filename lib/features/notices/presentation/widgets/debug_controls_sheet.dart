import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/app/theme/app_spacing.dart';
import 'package:notice_101/core/localization/locale_keys.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_providers.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_controller.dart';

class DebugControlsSheet extends ConsumerStatefulWidget {
  const DebugControlsSheet({super.key});

  @override
  ConsumerState<DebugControlsSheet> createState() => _DebugControlsSheetState();
}

class _DebugControlsSheetState extends ConsumerState<DebugControlsSheet> {
  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final textTheme = Theme.of(context).textTheme;
    final debugControl = ref.watch(noticeMockDebugControlProvider);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          tokens.spaceLg,
          tokens.spaceMd,
          tokens.spaceLg,
          tokens.spaceLg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: tokens.cardBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            SizedBox(height: tokens.spaceMd),
            Text(
              LocaleKeys.debugMenuTitle.tr(),
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: tokens.unreadText,
              ),
            ),
            SizedBox(height: tokens.spaceSm),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text(LocaleKeys.debugFailNextLoad.tr()),
              subtitle: Text(
                LocaleKeys.debugFailNextLoadDesc.tr(),
                style: textTheme.bodySmall?.copyWith(color: tokens.mutedText),
              ),
              value: debugControl.failNextLoadOnce,
              activeTrackColor: tokens.accent,
              onChanged: (value) {
                setState(() {
                  debugControl.failNextLoadOnce = value;
                });
              },
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text(LocaleKeys.debugFailNextSave.tr()),
              subtitle: Text(
                LocaleKeys.debugFailNextSaveDesc.tr(),
                style: textTheme.bodySmall?.copyWith(color: tokens.mutedText),
              ),
              value: debugControl.failNextSaveOnce,
              activeTrackColor: tokens.accent,
              onChanged: (value) {
                setState(() {
                  debugControl.failNextSaveOnce = value;
                });
              },
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text(LocaleKeys.debugEmptyMode.tr()),
              subtitle: Text(
                LocaleKeys.debugEmptyModeDesc.tr(),
                style: textTheme.bodySmall?.copyWith(color: tokens.mutedText),
              ),
              value: debugControl.simulateEmptyOnce,
              activeTrackColor: tokens.accent,
              onChanged: (value) {
                setState(() {
                  debugControl.simulateEmptyOnce = value;
                });
              },
            ),
            Divider(color: tokens.cardBorder),
            SizedBox(height: tokens.spaceXs),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      Navigator.of(context).pop();
                      await debugControl.resetAllReadStates();
                      await ref
                          .read(noticesControllerProvider.notifier)
                          .refresh(showSkeleton: true);
                    },
                    icon: const Icon(Icons.restart_alt_rounded, size: 18),
                    label: Text(LocaleKeys.debugResetNotices.tr()),
                  ),
                ),
                SizedBox(width: tokens.spaceSm),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {
                      Navigator.of(context).pop();
                      ref
                          .read(noticesControllerProvider.notifier)
                          .refresh(showSkeleton: true);
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: tokens.accent,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.refresh_rounded, size: 18),
                    label: Text(LocaleKeys.debugTriggerRefresh.tr()),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
