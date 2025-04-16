import 'package:intl/intl.dart';

extension NumberExtension on num {
  String formatNumber() {
    return NumberFormat('#.###').format(this);
  }

  String formatDateTimeUnit() {
    return this < 10 ? '0$this' : '$this';
  }
}
