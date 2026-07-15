import 'package:flutter/material.dart';

class AppShadows {
  static List<BoxShadow> soft({required bool isDark}) {
    return [
      BoxShadow(
        color: Colors.black.withOpacity(isDark ? 0.24 : 0.08),
        blurRadius: isDark ? 24 : 18,
        offset: const Offset(0, 10),
      ),
    ];
  }
}
