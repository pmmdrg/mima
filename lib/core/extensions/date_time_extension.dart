extension DateTimeExtension on DateTime {
  String format() {
    return '$day/$month/$year';
  }

  String formatWithTime() {
    return '${format()} $hour:$minute';
  }
}
