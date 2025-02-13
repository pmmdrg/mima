import 'package:flutter/material.dart';

class AppConstants {
  // Durations
  static const Duration mainAppAnimationDuration = Duration(
    milliseconds: 500,
  );
  static const Duration appBarAnimationDuration = Duration(
    milliseconds: 300,
  );
  static const Duration loadingAnimationDuration = Duration(
    seconds: 1,
  );

  // Curves
  static const Curve mainAppAnimationCurve = Curves.ease;

  // User Id
  static const int currentUserId = 2;
}

enum DragDirection { none, up, down, left, right }
