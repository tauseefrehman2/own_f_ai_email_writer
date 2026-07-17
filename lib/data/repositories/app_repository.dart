import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../models/app_card_models.dart';
import '../../models/app_entity_models.dart';
import '../../models/app_nav_item.dart';
import 'app_navigation_repository.dart';
import 'workspace_repository.dart';
import 'writing_repository.dart';

class AppRepository extends ChangeNotifier {
  AppRepository({
    AppNavigationRepository? navigationRepository,
    WritingRepository? writingRepository,
    WorkspaceRepository? workspaceRepository,
  })  : navigationRepository = navigationRepository ?? AppNavigationRepository(),
        writingRepository = writingRepository ?? WritingRepository(),
        workspaceRepository = workspaceRepository ?? WorkspaceRepository(),
        _ownsWritingRepository = writingRepository == null {
    this.writingRepository.addListener(_forwardChange);
  }

  final AppNavigationRepository navigationRepository;
  final WritingRepository writingRepository;
  final WorkspaceRepository workspaceRepository;
  final bool _ownsWritingRepository;

  void _forwardChange() => notifyListeners();

  @override
  void dispose() {
    writingRepository.removeListener(_forwardChange);
    if (_ownsWritingRepository) {
      writingRepository.dispose();
    }
    super.dispose();
  }

  List<AppNavItem> get bottomNavItems => navigationRepository.bottomNavItems;

  List<ActionCardModel> get homeActions => writingRepository.homeActions;

  List<StatCardModel> get homeStats {
    final favoriteCount = favoriteTemplates.length + recentDrafts.where(isDraftFavorite).length;
    return [
      StatCardModel(title: 'Drafts', value: '${recentDrafts.length}', delta: '+12 today', icon: Icons.note_alt_rounded, color: AppColors.primary),
      StatCardModel(title: 'Favorites', value: '$favoriteCount', delta: 'Saved locally', icon: Icons.favorite_rounded, color: AppColors.accent),
      StatCardModel(
        title: 'Templates',
        value: '${templates.length}',
        delta: '${templates.map((template) => template.category).toSet().length} categories',
        icon: Icons.grid_view_rounded,
        color: AppColors.success,
      ),
      StatCardModel(
        title: 'Tasks',
        value: '${tasks.length}',
        delta: '${tasks.where((task) => !task.isCompleted).length} due soon',
        icon: Icons.task_alt_rounded,
        color: AppColors.warning,
      ),
    ];
  }

  List<DraftModel> get recentDrafts => writingRepository.recentDrafts;
  List<TemplateModel> get favoriteTemplates => writingRepository.favoriteTemplates;
  List<PromptModel> get recentPrompts => writingRepository.recentPrompts;
  List<TemplateModel> get templates => writingRepository.templates;
  List<TemplateModel> get aiTools => writingRepository.aiTools;
  List<MessageModel> get historyMessages => writingRepository.historyMessages;

  bool isDraftFavorite(DraftModel model) => writingRepository.isDraftFavorite(model);
  void toggleDraftFavorite(DraftModel model) => writingRepository.toggleDraftFavorite(model);

  bool isTemplateFavorite(TemplateModel model) => writingRepository.isTemplateFavorite(model);
  void toggleTemplateFavorite(TemplateModel model) => writingRepository.toggleTemplateFavorite(model);
  DraftModel buildTemplateDraft(TemplateModel template) => writingRepository.buildTemplateDraft(template);
  String buildTemplateEmailBody(TemplateModel template) => writingRepository.buildTemplateEmailBody(template);

  bool isToolFavorite(TemplateModel model) => writingRepository.isToolFavorite(model);
  bool isToolFavoriteByTitle(String title) => writingRepository.isToolFavoriteByTitle(title);
  void toggleToolFavorite(TemplateModel model) => writingRepository.toggleToolFavorite(model);
  void toggleToolFavoriteByTitle(String title) => writingRepository.toggleToolFavoriteByTitle(title);

  Future<void> addDraft({
    required String subject,
    required String recipient,
    required String preview,
    bool favorite = false,
  }) {
    return writingRepository.addDraft(
      subject: subject,
      recipient: recipient,
      preview: preview,
      favorite: favorite,
    );
  }

  Future<void> replaceDraft(DraftModel oldDraft, DraftModel newDraft) {
    return writingRepository.replaceDraft(oldDraft, newDraft);
  }

  Future<void> deleteDraft(DraftModel draft) => writingRepository.deleteDraft(draft);

  Future<void> addHistoryMessage({
    required String sender,
    required String channel,
    required String subject,
    required String preview,
    required String time,
    bool pinned = false,
  }) {
    return writingRepository.addHistoryMessage(
      sender: sender,
      channel: channel,
      subject: subject,
      preview: preview,
      time: time,
      pinned: pinned,
    );
  }

  Future<void> deleteHistoryMessage(MessageModel message) => writingRepository.deleteHistoryMessage(message);

  List<ClientModel> get clients => workspaceRepository.clients;
  List<ProjectModel> get projects => workspaceRepository.projects;
  List<PaymentModel> get payments => workspaceRepository.payments;
  List<MeetingModel> get meetings => workspaceRepository.meetings;
  List<TaskModel> get tasks => workspaceRepository.tasks;
  List<ImportantDateModel> get importantDates => workspaceRepository.importantDates;
}
