import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_radius.dart';
import '../core/extensions/context_extensions.dart';
import '../models/app_entity_models.dart';
import 'app_widgets.dart';

class WorkspaceClientTile extends StatelessWidget {
  const WorkspaceClientTile({required this.client});

  final ClientModel client;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.1.h),
      child: AppGlassCard(
        child: Row(
          children: [
            CircleAvatar(radius: 6.w, child: Text(client.avatar)),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(client.name, style: context.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(client.lastMessage, style: context.textTheme.bodySmall),
                ],
              ),
            ),
            AppTag(label: client.platform),
          ],
        ),
      ),
    );
  }
}

class WorkspaceProjectTile extends StatelessWidget {
  const WorkspaceProjectTile({required this.project});

  final ProjectModel project;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.1.h),
      child: AppGlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(project.title, style: context.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(project.client, style: context.textTheme.bodySmall),
            const SizedBox(height: 10),
            LinearProgressIndicator(value: project.progress),
            const SizedBox(height: 8),
            Row(
              children: [
                AppTag(label: project.status),
                const Spacer(),
                Text(project.budget, style: context.textTheme.titleMedium),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class WorkspaceMessageTile extends StatelessWidget {
  const WorkspaceMessageTile({required this.message});

  final MessageModel message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.1.h),
      child: AppGlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(message.sender, style: context.textTheme.titleMedium)),
                if (message.isPinned) const Icon(Icons.push_pin_rounded),
              ],
            ),
            const SizedBox(height: 4),
            Text(message.subject, style: context.textTheme.bodyMedium),
            const SizedBox(height: 4),
            Text(message.preview, style: context.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class WorkspacePaymentTile extends StatelessWidget {
  const WorkspacePaymentTile({required this.payment});

  final PaymentModel payment;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.1.h),
      child: AppGlassCard(
        child: Row(
          children: [
            const Icon(Icons.receipt_long_rounded, color: AppColors.primary),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(payment.client, style: context.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(payment.date, style: context.textTheme.bodySmall),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(payment.amount, style: context.textTheme.titleMedium),
                const SizedBox(height: 4),
                AppTag(label: payment.status),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class WorkspaceTaskTile extends StatelessWidget {
  const WorkspaceTaskTile({required this.task});

  final TaskModel task;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.1.h),
      child: AppGlassCard(
        child: Row(
          children: [
            Icon(task.isCompleted ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded, color: task.isCompleted ? AppColors.success : AppColors.warning),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task.title, style: context.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(task.dueDate, style: context.textTheme.bodySmall),
                ],
              ),
            ),
            AppBadge(
              label: task.priority,
              color: task.priority == 'High' ? AppColors.error : task.priority == 'Medium' ? AppColors.warning : AppColors.success,
            ),
          ],
        ),
      ),
    );
  }
}

class WorkspaceMeetingTile extends StatelessWidget {
  const WorkspaceMeetingTile({required this.meeting});

  final MeetingModel meeting;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.1.h),
      child: AppGlassCard(
        child: Row(
          children: [
            const Icon(Icons.calendar_month_rounded, color: AppColors.primary),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(meeting.title, style: context.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text('${meeting.date} - ${meeting.time}', style: context.textTheme.bodySmall),
                ],
              ),
            ),
            AppTag(label: meeting.meetingType),
          ],
        ),
      ),
    );
  }
}

class WorkspaceDeadlineTile extends StatelessWidget {
  const WorkspaceDeadlineTile({required this.deadline});

  final ImportantDateModel deadline;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.1.h),
      child: AppGlassCard(
        child: Row(
          children: [
            const Icon(Icons.event_note_rounded, color: AppColors.primary),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(deadline.title, style: context.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(deadline.date, style: context.textTheme.bodySmall),
                ],
              ),
            ),
            AppTag(label: deadline.label),
          ],
        ),
      ),
    );
  }
}

class WorkspaceContactTile extends StatelessWidget {
  const WorkspaceContactTile({required this.contact});

  final ClientModel contact;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.1.h),
      child: AppGlassCard(
        child: Row(
          children: [
            CircleAvatar(child: Text(contact.avatar)),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(contact.name, style: context.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(contact.status, style: context.textTheme.bodySmall),
                ],
              ),
            ),
            AppTag(label: contact.platform),
          ],
        ),
      ),
    );
  }
}

class WorkspaceHubCard extends StatelessWidget {
  const WorkspaceHubCard({
    required this.title,
    required this.subtitle,
    required this.route,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final String route;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.1.h),
      child: AppGlassCard(
        onTap: () => Navigator.pushNamed(context, route),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.12),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Icon(icon, color: AppColors.primary),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: context.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(subtitle, style: context.textTheme.bodySmall),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }
}

