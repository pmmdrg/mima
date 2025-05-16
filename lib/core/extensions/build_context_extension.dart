import 'package:flutter/material.dart';
import 'package:mima_flutter/core/constants/colors.dart';

extension BuildContextExtension on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  Color get primary => Theme.of(this).brightness == Brightness.light
      ? AppColor.white
      : AppColor.black;

  Color get secondary => Theme.of(this).brightness == Brightness.light
      ? AppColor.black
      : AppColor.white;

  TextTheme get appTextTheme => Theme.of(this).textTheme;

  double get screenWidth => MediaQuery.sizeOf(this).width;

  double get screenHeight => MediaQuery.sizeOf(this).height;
}
