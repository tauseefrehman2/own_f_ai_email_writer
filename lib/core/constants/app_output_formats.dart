import 'package:flutter/material.dart';

class AppOutputFormatOption {
  const AppOutputFormatOption({
    required this.format,
    required this.title,
    required this.description,
    required this.icon,
  });

  final String format;
  final String title;
  final String description;
  final IconData icon;

  String get searchIndex => '$format $title $description';
}

class AppOutputFormats {
  static const List<AppOutputFormatOption> all = [
    AppOutputFormatOption(
      format: 'Email',
      title: 'Formal Email',
      description: 'Best for polished professional writing and structured replies.',
      icon: Icons.email_rounded,
    ),
    AppOutputFormatOption(
      format: 'WhatsApp',
      title: 'WhatsApp Message',
      description: 'Short, warm, and conversational for quick client communication.',
      icon: Icons.message_rounded,
    ),
    AppOutputFormatOption(
      format: 'LinkedIn',
      title: 'LinkedIn Note',
      description: 'Clean networking style with a professional first impression.',
      icon: Icons.business_center_rounded,
    ),
    AppOutputFormatOption(
      format: 'Fiverr',
      title: 'Fiverr Message',
      description: 'Friendly buyer-seller communication with a clear delivery focus.',
      icon: Icons.storefront_rounded,
    ),
    AppOutputFormatOption(
      format: 'Upwork',
      title: 'Upwork Proposal',
      description: 'Concise freelancer communication for proposals and updates.',
      icon: Icons.work_rounded,
    ),
    AppOutputFormatOption(
      format: 'SMS',
      title: 'SMS Text',
      description: 'Ultra-short and direct text for mobile-friendly delivery.',
      icon: Icons.sms_rounded,
    ),
  ];

  static AppOutputFormatOption byFormat(String format) {
    return all.firstWhere(
      (option) => option.format.toLowerCase() == format.toLowerCase(),
      orElse: () => all.first,
    );
  }
}
