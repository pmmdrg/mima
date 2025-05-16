import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/number_extension.dart';

extension DateTimeExtension on DateTime? {
  DateTime? get localTime => this?.toLocal();

  String formatDate() {
    final Duration difference =
        DateTime.now().difference(localTime ?? DateTime.now());

    if (difference.inDays < 365) {
      return '${localTime?.day.formatDateTimeUnit() ?? '-'}/${localTime?.month.formatDateTimeUnit() ?? '-'}';
    }

    return '${localTime?.day.formatDateTimeUnit() ?? '-'}/${localTime?.month.formatDateTimeUnit() ?? '-'}/${localTime?.year.formatDateTimeUnit() ?? '-'}';
  }

  String formatTime() {
    return '${localTime?.hour.formatDateTimeUnit() ?? '-'}:${localTime?.minute.formatDateTimeUnit() ?? '-'}';
  }

  String formatDateTime() {
    return '${formatDate()} ${formatTime()}';
  }

  String formatMessageTime() {
    final Duration difference =
        DateTime.now().difference(localTime ?? DateTime.now());

    if (difference.inHours < 24) {
      return formatTime();
    } else {
      return formatDateTime();
    }
  }

  String formatDifference(DateTime differenceWith) {
    final Duration difference =
        differenceWith.difference(localTime ?? DateTime.now());

    if (difference.inSeconds == 0) {
      return AppStrings.now;
    } else if (difference.inSeconds < 60) {
      return AppStrings.second(difference.inSeconds);
    } else if (difference.inMinutes < 60) {
      return AppStrings.minute(difference.inMinutes);
    } else if (difference.inHours < 24) {
      return AppStrings.hour(difference.inHours);
    } else if (difference.inDays < 10) {
      return AppStrings.day(difference.inDays);
    } else {
      return formatDateTime();
    }
  }
}
