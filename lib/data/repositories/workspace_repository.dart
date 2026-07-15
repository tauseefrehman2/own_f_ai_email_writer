import 'package:flutter/material.dart';

import '../../models/app_entity_models.dart';

class WorkspaceRepository {
  List<ClientModel> get clients => const [
        ClientModel(
          name: 'Acme Studio',
          platform: 'Upwork',
          avatar: 'AS',
          lastMessage: 'Waiting for the revised timeline.',
          status: 'Active',
        ),
        ClientModel(
          name: 'Horizon LLC',
          platform: 'Direct',
          avatar: 'HL',
          lastMessage: 'Please share the latest version.',
          status: 'Pending',
        ),
        ClientModel(
          name: 'Apex Solutions',
          platform: 'Fiverr',
          avatar: 'AP',
          lastMessage: 'Great, let\'s move forward.',
          status: 'Completed',
        ),
      ];

  List<ProjectModel> get projects => const [
        ProjectModel(
          title: 'Email Funnel Rewrite',
          client: 'Acme Studio',
          status: 'In Progress',
          budget: '\$1,200',
          remaining: '\$400',
          progress: 0.72,
        ),
        ProjectModel(
          title: 'LinkedIn Outreach Pack',
          client: 'Horizon LLC',
          status: 'Review',
          budget: '\$900',
          remaining: '\$150',
          progress: 0.56,
        ),
      ];

  List<PaymentModel> get payments => const [
        PaymentModel(client: 'Acme Studio', amount: '\$450', status: 'Paid', date: 'Jul 12'),
        PaymentModel(client: 'Horizon LLC', amount: '\$300', status: 'Pending', date: 'Jul 14'),
      ];

  List<MeetingModel> get meetings => const [
        MeetingModel(title: 'Discovery call', date: 'Jul 15', time: '10:00 AM', meetingType: 'Google Meet'),
        MeetingModel(title: 'Review session', date: 'Jul 16', time: '2:30 PM', meetingType: 'Zoom'),
      ];

  List<TaskModel> get tasks => const [
        TaskModel(title: 'Draft follow-up for Acme', dueDate: 'Today', priority: 'High', isCompleted: false),
        TaskModel(title: 'Review freelance proposal', dueDate: 'Tomorrow', priority: 'Medium', isCompleted: false),
        TaskModel(title: 'Send payment reminder', dueDate: 'Fri', priority: 'Low', isCompleted: true),
      ];

  List<ImportantDateModel> get importantDates => const [
        ImportantDateModel(title: 'Amina Birthday', date: 'Jul 18', label: 'Birthday'),
        ImportantDateModel(title: 'Project anniversary', date: 'Aug 02', label: 'Anniversary'),
        ImportantDateModel(title: 'Payment reminder', date: 'Aug 05', label: 'Reminder'),
      ];
}
