import 'package:flutter/material.dart';

class ActionCardModel {
  const ActionCardModel({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
    required this.gradientStart,
    required this.gradientEnd,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
  final Color gradientStart;
  final Color gradientEnd;
}

class StatCardModel {
  const StatCardModel({
    required this.title,
    required this.value,
    required this.delta,
    required this.icon,
    required this.color,
  });

  final String title;
  final String value;
  final String delta;
  final IconData icon;
  final Color color;
}

class SectionHeaderModel {
  const SectionHeaderModel({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;
}

class PromptModel {
  const PromptModel({
    required this.title,
    required this.prompt,
  });

  final String title;
  final String prompt;
}

class TimelineEntryModel {
  const TimelineEntryModel({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.isPinned,
  });

  final String title;
  final String subtitle;
  final String time;
  final bool isPinned;
}
