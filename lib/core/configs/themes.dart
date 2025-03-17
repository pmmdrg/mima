import 'package:flutter/material.dart';
import 'package:mima_flutter/core/constants/colors.dart';

class AppTheme {
  static final AppTheme instance = AppTheme._internal();

  AppTheme._internal();

  static const TextTheme appTextTheme = TextTheme(
    bodyMedium: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 14,
      color: AppColor.black,
    ),
    headlineMedium: TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 24,
      color: AppColor.black,
    ),
    titleMedium: TextStyle(
      fontWeight: FontWeight.w700,
      fontSize: 14,
      color: AppColor.black,
    ),
    titleLarge: TextStyle(
      fontWeight: FontWeight.w700,
      fontSize: 20,
      color: AppColor.black,
    ),
  );
}
