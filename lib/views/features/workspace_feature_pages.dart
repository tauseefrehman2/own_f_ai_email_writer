import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/helpers/app_ui_actions.dart';
import '../../core/routes/app_routes.dart';
import '../../data/repositories/app_repository.dart';
import '../../models/app_entity_models.dart';
import '../../viewmodels/feature_viewmodels.dart';
import '../../widgets/app_widgets.dart';

class SmartEmailAnalyzerPage extends StatelessWidget {
  const SmartEmailAnalyzerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SmartEmailAnalyzerViewModel(context.read<AppRepository>()),
      child: Consumer<SmartEmailAnalyzerViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Smart Email Analyzer',
            subtitle: 'Summary, contacts, tasks, calendar, and review actions',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSectionGrid(crossAxisCount: 2, children: vm.summary.map((item) => AppStatCard(model: item)).toList()),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Suggested actions', subtitle: 'Review dialog ready insights'),
                SizedBox(height: 1.h),
                ...vm.suggestions.map((suggestion) => Padding(
                      padding: EdgeInsets.only(bottom: 1.h),
                      child: AppGlassCard(
                        child: Row(
                          children: [
                            const Icon(Icons.bolt_rounded, color: AppColors.primary),
                            SizedBox(width: 2.8.w),
                            Expanded(child: Text(suggestion, style: context.textTheme.bodyMedium)),
                            TextButton(
                              onPressed: () {
                                AppConfirmationDialog.show(
                                  context,
                                  title: 'Review suggestion',
                                  message: suggestion,
                                  onConfirm: () => AppUiActions.showMessage(context, 'Suggestion accepted'),
                                );
                              },
                              child: const Text('Review'),
                            ),
                          ],
                        ),
                      ),
                    )),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Contacts', subtitle: 'People and organizations you can follow up'),
                SizedBox(height: 1.h),
                ...vm.contacts.map((contact) => _ContactTile(contact: contact)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Tasks', subtitle: 'Action items linked to the inbox'),
                SizedBox(height: 1.h),
                ...vm.tasks.map((task) => _TaskTile(task: task)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Calendar', subtitle: 'Meetings and time-sensitive updates'),
                SizedBox(height: 1.h),
                ...vm.calendar.map((meeting) => _MeetingTile(meeting: meeting)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Deadlines', subtitle: 'Important due dates and reminders'),
                SizedBox(height: 1.h),
                ...vm.deadlines.map((deadline) => _DeadlineTile(deadline: deadline)),
              ],
            ),
          );
        },
      ),
    );
  }
}

class FreelancerWorkspacePage extends StatelessWidget {
  const FreelancerWorkspacePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FreelancerWorkspaceViewModel(context.read<AppRepository>()),
      child: Consumer<FreelancerWorkspaceViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Freelancer Workspace',
            subtitle: 'Dashboards, clients, projects, messages, payments, tasks, meetings, files, and notes',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSectionGrid(crossAxisCount: 2, children: vm.stats.map((item) => AppStatCard(model: item)).toList()),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Quick Actions', subtitle: 'One-tap access to common workspace actions'),
                SizedBox(height: 1.h),
                Wrap(
                  spacing: 2.w,
                  runSpacing: 1.h,
                  children: const [
                    AppTag(label: 'New Client'),
                    AppTag(label: 'New Project'),
                    AppTag(label: 'New Task'),
                    AppTag(label: 'New Note'),
                  ],
                ),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Clients', subtitle: 'Active and recent client work'),
                SizedBox(height: 1.h),
                ...vm.clients.map((client) => _ClientTile(client: client)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Projects', subtitle: 'Project progress and budgets'),
                SizedBox(height: 1.h),
                ...vm.projects.map((project) => _ProjectTile(project: project)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Messages', subtitle: 'Recent communication history'),
                SizedBox(height: 1.h),
                ...vm.messages.map((message) => _MessageTile(message: message)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Payments', subtitle: 'Invoices, receipts, and pending amounts'),
                SizedBox(height: 1.h),
                ...vm.payments.map((payment) => _PaymentTile(payment: payment)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Tasks', subtitle: 'Keep delivery work moving'),
                SizedBox(height: 1.h),
                ...vm.tasks.map((task) => _TaskTile(task: task)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Meetings', subtitle: 'Calendar blocks and calls'),
                SizedBox(height: 1.h),
                ...vm.meetings.map((meeting) => _MeetingTile(meeting: meeting)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'More hubs', subtitle: 'Open deeper workspace surfaces'),
                SizedBox(height: 1.h),
                _HubCard(title: 'Client Profile', subtitle: 'Avatar, history, payments, notes, tasks, timeline', route: AppRoutes.clientProfile, icon: Icons.person_rounded),
                _HubCard(title: 'Project Details', subtitle: 'Budget, milestones, files, revisions, timeline', route: AppRoutes.projectDetails, icon: Icons.folder_rounded),
                _HubCard(title: 'AI Communication Generator', subtitle: 'Email, WhatsApp, LinkedIn, Fiverr, Upwork, SMS', route: AppRoutes.aiCommunicationGenerator, icon: Icons.chat_bubble_rounded),
                _HubCard(title: 'Message History', subtitle: 'Timeline, pinned, favorites, search, and filters', route: AppRoutes.messageHistory, icon: Icons.history_rounded),
              ],
            ),
          );
        },
      ),
    );
  }
}

class ClientProfilePage extends StatelessWidget {
  const ClientProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ClientProfileViewModel(context.read<AppRepository>()),
      child: Consumer<ClientProfileViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Client Profile',
            subtitle: 'A compact client relationship workspace',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppGlassCard(
                  child: Row(
                    children: [
                      CircleAvatar(radius: 7.w, child: Text(vm.client.avatar)),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(vm.client.name, style: context.textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text('${vm.client.platform} - ${vm.client.status}', style: context.textTheme.bodySmall),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Communication history', subtitle: 'Recent messages and threads'),
                SizedBox(height: 1.h),
                ...vm.history.map((message) => _MessageTile(message: message)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Payments', subtitle: 'Invoices and payment status'),
                SizedBox(height: 1.h),
                ...vm.payments.map((payment) => _PaymentTile(payment: payment)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Tasks', subtitle: 'Action items related to the client'),
                SizedBox(height: 1.h),
                ...vm.tasks.map((task) => _TaskTile(task: task)),
              ],
            ),
          );
        },
      ),
    );
  }
}

class ProjectDetailsPage extends StatelessWidget {
  const ProjectDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProjectDetailsViewModel(context.read<AppRepository>()),
      child: Consumer<ProjectDetailsViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Project Details',
            subtitle: 'Scope, revisions, files, milestones, and progress',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppGlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(vm.project.title, style: context.textTheme.titleLarge),
                      const SizedBox(height: 4),
                      Text(vm.project.client, style: context.textTheme.bodySmall),
                      const SizedBox(height: 12),
                      LinearProgressIndicator(value: vm.project.progress),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          AppTag(label: vm.project.status),
                          const Spacer(),
                          Text(vm.project.budget, style: context.textTheme.titleMedium),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text('Remaining: ${vm.project.remaining}', style: context.textTheme.bodySmall),
                    ],
                  ),
                ),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Milestones', subtitle: 'Tracked delivery stages'),
                SizedBox(height: 1.h),
                ...vm.milestones.map((milestone) => Padding(
                      padding: EdgeInsets.only(bottom: 1.1.h),
                      child: AppGlassCard(
                        child: Row(
                          children: [
                            const Icon(Icons.flag_rounded, color: AppColors.primary),
                            SizedBox(width: 3.w),
                            Text(milestone, style: context.textTheme.titleMedium),
                          ],
                        ),
                      ),
                    )),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Requirements', subtitle: 'Core delivery expectations'),
                SizedBox(height: 1.h),
                ...vm.requirements.map((req) => Padding(
                      padding: EdgeInsets.only(bottom: 1.h),
                      child: AppGlassCard(
                        child: Text(req, style: context.textTheme.bodyMedium),
                      ),
                    )),
              ],
            ),
          );
        },
      ),
    );
  }
}

class AICommunicationGeneratorPage extends StatelessWidget {
  const AICommunicationGeneratorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AICommunicationGeneratorViewModel(),
      child: Consumer<AICommunicationGeneratorViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'AI Communication Generator',
            subtitle: 'Email, WhatsApp, LinkedIn, Fiverr, Upwork, and SMS formats',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppCustomizationChips(title: 'Format', values: vm.formats, selected: vm.format, onChanged: vm.setFormat),
                AppCustomizationChips(title: 'Tone', values: vm.tones, selected: vm.tone, onChanged: vm.setTone),
                AppCustomizationChips(title: 'Platform', values: vm.platforms, selected: vm.platform, onChanged: vm.setPlatform),
                SizedBox(height: 2.h),
                AppGlassCard(child: Text(vm.preview, style: context.textTheme.bodyMedium)),
                SizedBox(height: 2.h),
                Wrap(
                  spacing: 2.w,
                  runSpacing: 1.h,
                  children: [
                    AppOutlinedButton(
                      label: 'Copy',
                      onPressed: () async {
                        final edited = await AppUiActions.editText(
                          context,
                          initialValue: vm.preview,
                          title: 'Edit before copy',
                        );
                        if (edited != null) {
                          await AppUiActions.copyText(context, edited);
                        }
                      },
                    ),
                    AppOutlinedButton(
                      label: 'Share',
                      onPressed: () async {
                        final edited = await AppUiActions.editText(
                          context,
                          initialValue: vm.preview,
                          title: 'Edit before share',
                        );
                        if (edited != null) {
                          await AppUiActions.shareText(context, edited);
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class MessageHistoryPage extends StatelessWidget {
  const MessageHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MessageHistoryViewModel(context.read<AppRepository>()),
      child: Consumer<MessageHistoryViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Message History',
            subtitle: 'Timeline view with search, filters, pinned, and favorites',
            child: Column(
              children: [
                AppSearchBar(hintText: 'Search messages', onChanged: vm.updateSearch),
                SizedBox(height: 1.6.h),
                SizedBox(
                  height: 5.2.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: vm.filters.length,
                    separatorBuilder: (_, __) => SizedBox(width: 2.w),
                    itemBuilder: (_, index) {
                      final filter = vm.filters[index];
                      return AppChip(
                        label: filter,
                        selected: filter == vm.selectedFilter,
                        onTap: () => vm.setFilter(filter),
                      );
                    },
                  ),
                ),
                SizedBox(height: 1.6.h),
                ...vm.messages.map((message) => Padding(
                      padding: EdgeInsets.only(bottom: 1.2.h),
                      child: AppGlassCard(
                        child: Row(
                          children: [
                            const Icon(Icons.message_rounded, color: AppColors.primary),
                            SizedBox(width: 3.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(message.sender, style: context.textTheme.titleMedium),
                                  const SizedBox(height: 4),
                                  Text(message.subject, style: context.textTheme.labelMedium),
                                  const SizedBox(height: 4),
                                  Text(message.preview, style: context.textTheme.bodySmall),
                                ],
                              ),
                            ),
                            if (message.isPinned) const Icon(Icons.push_pin_rounded),
                          ],
                        ),
                      ),
                    )),
              ],
            ),
          );
        },
      ),
    );
  }
}

class SmartDashboardPage extends StatelessWidget {
  const SmartDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SmartDashboardViewModel(context.read<AppRepository>()),
      child: Consumer<SmartDashboardViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Smart Dashboard',
            subtitle: 'Charts UI, statistics, follow-ups, and important schedules',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSectionGrid(crossAxisCount: 2, children: vm.stats.map((item) => AppStatCard(model: item)).toList()),
                SizedBox(height: 2.h),
                AppGlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Performance trend', style: context.textTheme.titleMedium),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 16.h,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: List.generate(
                            6,
                            (index) => Expanded(
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 1.w),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
                                  height: (index + 3) * 2.1.h,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withOpacity(0.35 + (index * 0.06)),
                                    borderRadius: BorderRadius.circular(AppRadius.md),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Upcoming tasks', subtitle: 'Work that needs attention soon'),
                SizedBox(height: 1.h),
                ...vm.tasks.map((task) => _TaskTile(task: task)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Payments', subtitle: 'Revenue activity and pending bills'),
                SizedBox(height: 1.h),
                ...vm.payments.map((payment) => _PaymentTile(payment: payment)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Meetings', subtitle: 'Scheduled calls and reviews'),
                SizedBox(height: 1.h),
                ...vm.meetings.map((meeting) => _MeetingTile(meeting: meeting)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Recent clients', subtitle: 'People who moved through the pipeline'),
                SizedBox(height: 1.h),
                ...vm.clients.map((client) => _ClientTile(client: client)),
              ],
            ),
          );
        },
      ),
    );
  }
}

class FollowUpSystemPage extends StatelessWidget {
  const FollowUpSystemPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FollowUpSystemViewModel(context.read<AppRepository>()),
      child: Consumer<FollowUpSystemViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Follow-up System',
            subtitle: 'Reminder cards for upcoming, completed, and pending follow-ups',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 2.w,
                  children: vm.tabs
                      .map(
                        (tab) => AppChip(
                          label: tab,
                          selected: vm.selectedTab == tab,
                          onTap: () => vm.setTab(tab),
                        ),
                      )
                      .toList(),
                ),
                SizedBox(height: 2.h),
                ...vm.reminders.map((task) => _TaskTile(task: task)),
              ],
            ),
          );
        },
      ),
    );
  }
}

class LoveMessageGeneratorPage extends StatelessWidget {
  const LoveMessageGeneratorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LoveMessageGeneratorViewModel(),
      child: Consumer<LoveMessageGeneratorViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Love Message Generator',
            subtitle: 'Elegant romantic message composition',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(controller: vm.recipientController, decoration: const InputDecoration(labelText: 'Recipient')),
                SizedBox(height: 1.2.h),
                TextField(controller: vm.memoryController, maxLines: 3, decoration: const InputDecoration(labelText: 'Memory')),
                AppCustomizationChips(title: 'Relationship', values: vm.relationships, selected: vm.relationship, onChanged: vm.setRelationship),
                AppCustomizationChips(title: 'Occasion', values: vm.occasions, selected: vm.occasion, onChanged: vm.setOccasion),
                AppCustomizationChips(title: 'Tone', values: vm.tones, selected: vm.tone, onChanged: vm.setTone),
                AppCustomizationChips(title: 'Length', values: vm.lengths, selected: vm.length, onChanged: vm.setLength),
                AppCustomizationChips(title: 'Language', values: vm.languages, selected: vm.language, onChanged: vm.setLanguage),
                AppCustomizationChips(title: 'Emoji', values: vm.emojiLevels, selected: vm.emoji, onChanged: vm.setEmoji),
                SizedBox(height: 2.h),
                AppPrimaryButton(
                  label: 'Generate',
                  onPressed: () => AppUiActions.showMessage(context, 'Love message generated'),
                  icon: Icons.favorite_rounded,
                ),
                SizedBox(height: 2.h),
                AppGlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Preview', style: context.textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Text(vm.preview, style: context.textTheme.bodyMedium),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 2.w,
                        children: [
                          AppOutlinedButton(
                            label: 'Copy',
                            onPressed: () async {
                              final edited = await AppUiActions.editText(
                                context,
                                initialValue: vm.preview,
                                title: 'Edit before copy',
                              );
                              if (edited != null) {
                                await AppUiActions.copyText(context, edited);
                              }
                            },
                          ),
                          AppOutlinedButton(
                            label: 'Share',
                            onPressed: () async {
                              final edited = await AppUiActions.editText(
                                context,
                                initialValue: vm.preview,
                                title: 'Edit before share',
                              );
                              if (edited != null) {
                                await AppUiActions.shareText(context, edited);
                              }
                            },
                          ),
                          AppFavoriteIconButton(
                            isFavorite: vm.isFavorite,
                            onPressed: vm.toggleFavorite,
                            size: 18,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class ValentineGeneratorPage extends StatelessWidget {
  const ValentineGeneratorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ValentineGeneratorViewModel(),
      child: Consumer<ValentineGeneratorViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Valentine Generator',
            subtitle: 'Card-based romantic content categories',
            child: GridView.builder(
              itemCount: vm.categories.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.05,
                mainAxisSpacing: 2.h,
                crossAxisSpacing: 3.w,
              ),
              itemBuilder: (_, index) {
                final item = vm.categories[index];
                return AppGlassCard(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.favorite_rounded, color: AppColors.accent),
                        const SizedBox(height: 8),
                        Text(item, style: context.textTheme.titleMedium),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class GreetingGeneratorPage extends StatelessWidget {
  const GreetingGeneratorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GreetingGeneratorViewModel(),
      child: Consumer<GreetingGeneratorViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Greeting Generator',
            subtitle: 'Birthday, wedding, anniversary, seasonal, and more',
            child: Wrap(
              spacing: 2.w,
              runSpacing: 1.h,
              children: vm.categories.map((item) => AppTag(label: item)).toList(),
            ),
          );
        },
      ),
    );
  }
}

class MessageGeneratorsPage extends StatelessWidget {
  const MessageGeneratorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MessageGeneratorsViewModel(),
      child: Consumer<MessageGeneratorsViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Message Generators',
            subtitle: 'A clean landing page for every message category',
            child: GridView.builder(
              itemCount: vm.generators.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.08,
                mainAxisSpacing: 2.h,
                crossAxisSpacing: 3.w,
              ),
              itemBuilder: (_, index) {
                final item = vm.generators[index];
                return AppGlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(item.icon, color: AppColors.primary),
                      const Spacer(),
                      Text(item.title, style: context.textTheme.titleMedium),
                      const SizedBox(height: 4),
                      Text(item.description, style: context.textTheme.bodySmall),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class SavedImportantDatesPage extends StatelessWidget {
  const SavedImportantDatesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SavedImportantDatesViewModel(context.read<AppRepository>()),
      child: Consumer<SavedImportantDatesViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Saved Important Dates',
            subtitle: 'Birthday, anniversary, and reminder calendar cards',
            child: Column(
              children: vm.dates.map((date) => Padding(
                    padding: EdgeInsets.only(bottom: 1.2.h),
                    child: AppGlassCard(
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(3.w),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(AppRadius.md),
                            ),
                            child: const Icon(Icons.event_available_rounded, color: AppColors.primary),
                          ),
                          SizedBox(width: 3.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(date.title, style: context.textTheme.titleMedium),
                                const SizedBox(height: 4),
                                Text(date.date, style: context.textTheme.bodySmall),
                              ],
                            ),
                          ),
                          AppTag(label: date.label),
                        ],
                      ),
                    ),
                  )).toList(),
            ),
          );
        },
      ),
    );
  }
}

class _ClientTile extends StatelessWidget {
  const _ClientTile({required this.client});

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

class _ProjectTile extends StatelessWidget {
  const _ProjectTile({required this.project});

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

class _MessageTile extends StatelessWidget {
  const _MessageTile({required this.message});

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

class _PaymentTile extends StatelessWidget {
  const _PaymentTile({required this.payment});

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

class _TaskTile extends StatelessWidget {
  const _TaskTile({required this.task});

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

class _MeetingTile extends StatelessWidget {
  const _MeetingTile({required this.meeting});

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

class _DeadlineTile extends StatelessWidget {
  const _DeadlineTile({required this.deadline});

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

class _ContactTile extends StatelessWidget {
  const _ContactTile({required this.contact});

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

class _HubCard extends StatelessWidget {
  const _HubCard({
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
