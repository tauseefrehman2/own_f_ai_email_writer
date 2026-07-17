import 'package:flutter/material.dart';

class AppDurations {
  static const Duration fast = Duration(milliseconds: 180);
  static const Duration medium = Duration(milliseconds: 280);
  static const Duration slow = Duration(milliseconds: 420);

  static const Curve standard = Curves.easeOutCubic;
  static const Curve emphasized = Curves.easeOutCubic;
  static const Curve entrance = Curves.easeOut;
}

class AppDuration {
  static const Duration fast = AppDurations.fast;
  static const Duration medium = AppDurations.medium;
  static const Duration slow = AppDurations.slow;

  static const Curve standard = AppDurations.standard;
}
