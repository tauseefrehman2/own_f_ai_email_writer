import 'package:flutter/material.dart';

class TemplateModel {
  const TemplateModel({
    required this.title,
    required this.category,
    required this.description,
    required this.icon,
    required this.isFavorite,
  });

  final String title;
  final String category;
  final String description;
  final IconData icon;
  final bool isFavorite;
}

class DraftModel {
  const DraftModel({
    required this.subject,
    required this.recipient,
    required this.preview,
    required this.timeAgo,
    required this.isFavorite,
  });

  final String subject;
  final String recipient;
  final String preview;
  final String timeAgo;
  final bool isFavorite;
}

class ClientModel {
  const ClientModel({
    required this.name,
    required this.platform,
    required this.avatar,
    required this.lastMessage,
    required this.status,
  });

  final String name;
  final String platform;
  final String avatar;
  final String lastMessage;
  final String status;
}

class ProjectModel {
  const ProjectModel({
    required this.title,
    required this.client,
    required this.status,
    required this.budget,
    required this.remaining,
    required this.progress,
  });

  final String title;
  final String client;
  final String status;
  final String budget;
  final String remaining;
  final double progress;
}

class MessageModel {
  const MessageModel({
    required this.sender,
    required this.channel,
    required this.subject,
    required this.preview,
    required this.time,
    required this.isPinned,
  });

  final String sender;
  final String channel;
  final String subject;
  final String preview;
  final String time;
  final bool isPinned;
}

class TaskModel {
  const TaskModel({
    required this.title,
    required this.dueDate,
    required this.priority,
    required this.isCompleted,
  });

  final String title;
  final String dueDate;
  final String priority;
  final bool isCompleted;
}

class PaymentModel {
  const PaymentModel({
    required this.client,
    required this.amount,
    required this.status,
    required this.date,
  });

  final String client;
  final String amount;
  final String status;
  final String date;
}

class MeetingModel {
  const MeetingModel({
    required this.title,
    required this.date,
    required this.time,
    required this.meetingType,
  });

  final String title;
  final String date;
  final String time;
  final String meetingType;
}

class ImportantDateModel {
  const ImportantDateModel({
    required this.title,
    required this.date,
    required this.label,
  });

  final String title;
  final String date;
  final String label;
}
