import 'package:intl/intl.dart';

extension NumberExtension on num {
  String formatNumber() {
    return NumberFormat('#.###').format(this);
  }
}
