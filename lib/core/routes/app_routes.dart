import 'package:flutter/material.dart';

import '../../models/app_entity_models.dart';
import '../../views/screens/ai_communication_generator_page.dart';
import '../../views/screens/ai_tools_page.dart';
import '../../views/screens/client_profile_page.dart';
import '../../views/screens/email_customization_page.dart';
import '../../views/screens/email_generator_page.dart';
import '../../views/screens/email_history_page.dart';
import '../../views/screens/email_templates_page.dart';
import '../../views/screens/follow_up_system_page.dart';
import '../../views/screens/freelancer_workspace_page.dart';
import '../../views/screens/generator_tool_detail_page.dart';
import '../../views/screens/greeting_generator_page.dart';
import '../../views/screens/history_page.dart';
import '../../views/screens/history_detail_page.dart';
import '../../views/screens/home_page.dart';
import '../../views/screens/important_dates_page.dart';
import '../../views/screens/love_message_generator_page.dart';
import '../../views/screens/meeting_request_page.dart';
import '../../views/screens/message_generators_page.dart';
import '../../views/screens/message_history_page.dart';
import '../../views/screens/other_message_generators_page.dart';
import '../../views/screens/project_details_page.dart';
import '../../views/screens/reply_email_page.dart';
import '../../views/screens/saved_important_dates_page.dart';
import '../../views/screens/settings_page.dart';
import '../../views/screens/smart_dashboard_page.dart';
import '../../views/screens/smart_email_analyzer_page.dart';
import '../../views/screens/stylish_message_page.dart';
import '../../views/screens/task_manager_page.dart';
import '../../views/screens/templates_page.dart';
import '../../views/screens/thank_you_message_page.dart';
import '../../views/screens/valentine_generator_page.dart';
import '../../views/screens/workspace_page.dart';
import '../../views/shell/root_shell.dart';

class AppRoutes {
  static const String root = '/';
  static const String home = '/home';
  static const String templates = '/templates';
  static const String workspace = '/workspace';
  static const String history = '/history';
  static const String historyDetail = '/history-detail';
  static const String settingsRoute = '/settings';
  static const String settings = settingsRoute;
  static const String emailGenerator = '/email-generator';
  static const String replyEmail = '/reply-email';
  static const String emailCustomization = '/email-customization';
  static const String emailTemplates = '/email-templates';
  static const String aiTools = '/ai-tools';
  static const String emailHistory = '/email-history';
  static const String smartEmailAnalyzer = '/smart-email-analyzer';
  static const String freelancerWorkspace = '/freelancer-workspace';
  static const String clientProfile = '/client-profile';
  static const String projectDetails = '/project-details';
  static const String aiCommunicationGenerator = '/ai-communication-generator';
  static const String messageHistory = '/message-history';
  static const String smartDashboard = '/smart-dashboard';
  static const String followUpSystem = '/follow-up-system';
  static const String loveMessageGenerator = '/love-message-generator';
  static const String valentineGenerator = '/valentine-generator';
  static const String greetingGenerator = '/greeting-generator';
  static const String stylishMessage = '/stylish-message';
  static const String messageGenerators = '/message-generators';
  static const String savedImportantDates = '/saved-important-dates';
  static const String toolDetail = '/tool-detail';
  static const String thankYouMessages = '/thank-you-messages';
  static const String otherMessages = '/other-messages';
  static const String meetingRequest = '/meeting-request';
  static const String importantDates = '/important-dates';
  static const String taskManager = '/task-manager';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case root:
        return _route(const RootShell(), settings);
      case home:
        return _route(const HomePage(), settings);
      case templates:
        return _route(const TemplatesPage(), settings);
      case workspace:
        return _route(const WorkspacePage(), settings);
      case history:
        return _route(const HistoryPage(), settings);
      case historyDetail:
        return _route(
          HistoryDetailPage(
            message: settings.arguments is MessageModel
                ? settings.arguments as MessageModel
                : const MessageModel(
                    sender: 'Unknown',
                    channel: 'Email',
                    subject: 'History item',
                    preview: 'No content available.',
                    time: 'Now',
                    isPinned: false,
                  ),
          ),
          settings,
        );
      case settingsRoute:
        return _route(const SettingsPage(), settings);
      case emailGenerator:
        final args = settings.arguments;
        return _route(
          EmailGeneratorPage(
            initialDraft: args is DraftModel
                ? args
                : args is MessageModel
                    ? DraftModel(
                        subject: args.subject,
                        recipient: args.sender,
                        preview: args.preview,
                        timeAgo: args.time,
                        isFavorite: args.isPinned,
                      )
                    : null,
          ),
          settings,
        );
      case replyEmail:
        return _route(const ReplyEmailPage(), settings);
      case emailCustomization:
        return _route(const EmailCustomizationPage(), settings);
      case emailTemplates:
        return _route(const EmailTemplatesPage(), settings);
      case aiTools:
        return _route(const AIToolsPage(), settings);
      case emailHistory:
        return _route(const EmailHistoryPage(), settings);
      case smartEmailAnalyzer:
        return _route(const SmartEmailAnalyzerPage(), settings);
      case freelancerWorkspace:
        return _route(const FreelancerWorkspacePage(), settings);
      case clientProfile:
        return _route(const ClientProfilePage(), settings);
      case projectDetails:
        return _route(const ProjectDetailsPage(), settings);
      case aiCommunicationGenerator:
        return _route(const AICommunicationGeneratorPage(), settings);
      case messageHistory:
        return _route(const MessageHistoryPage(), settings);
      case smartDashboard:
        return _route(const SmartDashboardPage(), settings);
      case followUpSystem:
        return _route(const FollowUpSystemPage(), settings);
      case loveMessageGenerator:
        return _route(const LoveMessageGeneratorPage(), settings);
      case valentineGenerator:
        return _route(const ValentineGeneratorPage(), settings);
      case greetingGenerator:
        return _route(const GreetingGeneratorPage(), settings);
      case stylishMessage:
        return _route(const StylishMessagePage(), settings);
      case messageGenerators:
        return _route(const MessageGeneratorsPage(), settings);
      case savedImportantDates:
        return _route(const SavedImportantDatesPage(), settings);
      case thankYouMessages:
        return _route(const ThankYouMessagePage(), settings);
      case otherMessages:
        return _route(const OtherMessageGeneratorsPage(), settings);
      case meetingRequest:
        return _route(const MeetingRequestPage(), settings);
      case importantDates:
        return _route(const ImportantDatesPage(), settings);
      case taskManager:
        return _route(const TaskManagerPage(), settings);
      case toolDetail:
        return _route(
          GeneratorToolDetailPage(
            title: settings.arguments is String ? settings.arguments as String : 'Tool Detail',
          ),
          settings,
        );
      default:
        return _route(const RootShell(), settings);
    }
  }

  static MaterialPageRoute<dynamic> _route(Widget child, RouteSettings settings) {
    return MaterialPageRoute<dynamic>(
      builder: (_) => child,
      settings: settings,
    );
  }
}
