import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

enum NoticeCategory {
  exams,
  classes,
  general;

  static NoticeCategory fromRaw(String raw) {
    return switch (raw.toLowerCase()) {
      'exams' => NoticeCategory.exams,
      'classes' => NoticeCategory.classes,
      _ => NoticeCategory.general,
    };
  }
}

@freezed
abstract class Notice with _$Notice {
  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? attachmentUrl,
    String? attachmentLabelEn,
    String? attachmentLabelBn,
  }) = _Notice;
}

extension NoticeX on Notice {
  String localizedTitle(String languageCode) =>
      languageCode == 'bn' ? titleBn : titleEn;

  String localizedBody(String languageCode) =>
      languageCode == 'bn' ? bodyBn : bodyEn;

  String? localizedAttachmentLabel(String languageCode) =>
      languageCode == 'bn' ? attachmentLabelBn : attachmentLabelEn;

  bool get hasAttachment =>
      attachmentUrl != null && attachmentUrl!.trim().isNotEmpty;

  /// Formats `"HH:mm:ss"` or ISO-8601 timestamps into calm, locale-aware text.
  String formattedTime(String languageCode) {
    final timePart = _extractTimeParts(publishedAt);
    if (timePart == null) return publishedAt;

    final (hour24, minute) = timePart;
    final periodEn = hour24 >= 12 ? 'PM' : 'AM';
    final hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12;
    final mm = minute.toString().padLeft(2, '0');

    if (languageCode == 'bn') {
      final bnPeriod = _banglaDayPeriod(hour24);
      final bnHour = _toBanglaDigits('$hour12');
      final bnMin = _toBanglaDigits(mm);
      return '$bnPeriod $bnHour:$bnMin';
    }
    return '$hour12:$mm $periodEn';
  }

  static (int, int)? _extractTimeParts(String raw) {
    final trimmed = raw.trim();
    final isoParsed = DateTime.tryParse(trimmed);
    if (isoParsed != null) {
      return (isoParsed.hour, isoParsed.minute);
    }
    final segments = trimmed.split(':');
    if (segments.length < 2) return null;
    final hour = int.tryParse(segments[0]);
    final minute = int.tryParse(segments[1]);
    if (hour == null || minute == null) return null;
    if (hour < 0 || hour > 23 || minute < 0 || minute > 59) return null;
    return (hour, minute);
  }

  static String _banglaDayPeriod(int hour24) {
    if (hour24 >= 5 && hour24 < 12) return 'সকাল';
    if (hour24 >= 12 && hour24 < 15) return 'দুপুর';
    if (hour24 >= 15 && hour24 < 18) return 'বিকাল';
    if (hour24 >= 18 && hour24 < 20) return 'সন্ধ্যা';
    return 'রাত';
  }

  static String _toBanglaDigits(String input) {
    const en = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const bn = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
    var out = input;
    for (var i = 0; i < 10; i++) {
      out = out.replaceAll(en[i], bn[i]);
    }
    return out;
  }
}
