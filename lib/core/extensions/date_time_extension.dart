import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/number_extension.dart';

extension DateTimeExtension on DateTime {
  DateTime get localTime => toLocal();

  String format() {
    return '${localTime.day.formatDateTimeUnit()}/${localTime.month.formatDateTimeUnit()}/${localTime.year.formatDateTimeUnit()}';
  }

  String formatWithTime() {
    return '${format()} ${localTime.hour.formatDateTimeUnit()}:${localTime.minute.formatDateTimeUnit()}';
  }

  String formatMessageTime() {
    final Duration difference = DateTime.now().difference(localTime);

    if (difference.inHours < 24) {
      return '${localTime.hour.formatDateTimeUnit()}:${localTime.minute.formatDateTimeUnit()}';
    } else if (difference.inDays < 8) {
      return AppStrings.day(difference.inDays);
    } else {
      return format();
    }
  }

  String formatDifference(DateTime differenceWith) {
    final Duration difference = differenceWith.difference(localTime);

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
      return formatWithTime();
    }
  }
}
