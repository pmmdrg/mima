import 'package:flutter/material.dart';

class AppConstants {
  // Durations
  static const Duration mainAppAnimationDuration = Duration(milliseconds: 500);
  static const Duration messageDuration = Duration(milliseconds: 100);
  static const Duration appBarAnimationDuration = Duration(milliseconds: 300);
  static const Duration loadingAnimationDuration = Duration(seconds: 1);
  static const Duration toastDuration = Duration(seconds: 3);

  // Curves
  static const Curve mainAppAnimationCurve = Curves.ease;

  // User Id
  static const String currentAccountId = '2';
}

enum DragDirection { none, up, down, left, right }

enum Role { admin, user }

enum TimeUnit { second, minute, hour, day }

enum RoomType { personal, group }
