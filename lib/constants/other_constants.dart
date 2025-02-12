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
}

enum DragDirection { none, up, down, left, right }
