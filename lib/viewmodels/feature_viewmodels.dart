import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../data/repositories/app_repository.dart';
import '../models/app_card_models.dart';
import '../models/app_entity_models.dart';
import 'base_screen_viewmodel.dart';
import 'theme_viewmodel.dart';

class HomeViewModel extends BaseScreenViewModel {
  HomeViewModel(this._repository);

  final AppRepository _repository;

  List<ActionCardModel> get quickActions => _repository.homeActions;
  List<StatCardModel> get stats {
    final favoriteCount = _repository.favoriteTemplates.length + _repository.recentDrafts.where(_repository.isDraftFavorite).length;
    return [
      StatCardModel(title: 'Drafts', value: '${_repository.recentDrafts.length}', delta: '+12 today', icon: Icons.note_alt_rounded, color: AppColors.primary),
      StatCardModel(title: 'Favorites', value: '$favoriteCount', delta: 'Saved locally', icon: Icons.favorite_rounded, color: AppColors.accent),
      StatCardModel(
        title: 'Templates',
        value: '${_repository.templates.length}',
        delta: '${_repository.templates.map((template) => template.category).toSet().length} categories',
        icon: Icons.grid_view_rounded,
        color: AppColors.success,
      ),
      StatCardModel(title: 'Tasks', value: '${_repository.tasks.length}', delta: '${_repository.tasks.where((task) => !task.isCompleted).length} due soon', icon: Icons.task_alt_rounded, color: AppColors.warning),
    ];
  }

  List<DraftModel> get recentDrafts {
    return _repository.recentDrafts.where((draft) {
      return searchQuery.isEmpty ||
          draft.subject.toLowerCase().contains(searchQuery.toLowerCase()) ||
          draft.recipient.toLowerCase().contains(searchQuery.toLowerCase()) ||
          draft.preview.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList(growable: false);
  }

  List<TemplateModel> get favoriteTemplates {
    return _repository.favoriteTemplates.where((template) {
      return searchQuery.isEmpty ||
          template.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          template.description.toLowerCase().contains(searchQuery.toLowerCase()) ||
          template.category.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList(growable: false);
  }

  List<PromptModel> get recentPrompts {
    return _repository.recentPrompts.where((prompt) {
      return searchQuery.isEmpty ||
          prompt.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          prompt.prompt.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList(growable: false);
  }
}

class TemplatesViewModel extends BaseScreenViewModel {
  TemplatesViewModel(this._repository);

  final AppRepository _repository;
  String _selectedCategory = 'All';

  String get selectedCategory => _selectedCategory;

  List<String> get categories => const ['All', 'Business', 'Career', 'Marketing', 'Personal', 'Seasonal'];

  List<TemplateModel> get templates {
    return _repository.templates.where((template) {
      final matchesCategory = _selectedCategory == 'All' || template.category == _selectedCategory;
      final matchesSearch = searchQuery.isEmpty ||
          template.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          template.description.toLowerCase().contains(searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList(growable: false);
  }

  void selectCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }
}

class WorkspaceViewModel extends BaseScreenViewModel {
  WorkspaceViewModel(this._repository);

  final AppRepository _repository;

  List<StatCardModel> get stats => const [
        StatCardModel(title: 'Projects', value: '18', delta: '5 active', icon: Icons.folder_copy_rounded, color: AppColors.primary),
        StatCardModel(title: 'Clients', value: '11', delta: '3 in review', icon: Icons.people_alt_rounded, color: AppColors.accent),
        StatCardModel(title: 'Revenue', value: '\$12.4k', delta: '+18%', icon: Icons.payments_rounded, color: AppColors.success),
        StatCardModel(title: 'Tasks', value: '27', delta: '8 due', icon: Icons.checklist_rounded, color: AppColors.warning),
      ];

  List<ClientModel> get clients => _repository.clients;
  List<ProjectModel> get projects => _repository.projects;
  List<PaymentModel> get payments => _repository.payments;
  List<MeetingModel> get meetings => _repository.meetings;
}

class HistoryViewModel extends BaseScreenViewModel {
  HistoryViewModel(this._repository);

  final AppRepository _repository;
  String _selectedFilter = 'All';

  String get selectedFilter => _selectedFilter;

  List<String> get filters => const ['All', 'Favorites', 'Pinned', 'Recent'];

  List<MessageModel> get history {
    return _repository.historyMessages.where((item) {
      final matchesSearch = searchQuery.isEmpty ||
          item.sender.toLowerCase().contains(searchQuery.toLowerCase()) ||
          item.subject.toLowerCase().contains(searchQuery.toLowerCase()) ||
          item.preview.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesFilter = _selectedFilter == 'All' ||
          (_selectedFilter == 'Favorites' && item.isPinned) ||
          (_selectedFilter == 'Pinned' && item.isPinned) ||
          _selectedFilter == 'Recent';
      return matchesSearch && matchesFilter;
    }).toList(growable: false);
  }

  void selectFilter(String filter) {
    if (_selectedFilter == filter) return;
    _selectedFilter = filter;
    notifyListeners();
  }
}

class SettingsViewModel extends BaseScreenViewModel {
  SettingsViewModel(this._themeViewModel);

  final ThemeViewModel _themeViewModel;

  ThemeMode get themeMode => _themeViewModel.themeMode;
  double get fontScale => _themeViewModel.fontScale;

  List<String> get languages => const ['English', 'Urdu', 'Arabic', 'Spanish'];
  List<String> get fontSizes => const ['Small', 'Default', 'Large'];
  bool notificationsEnabled = true;

  Future<void> setThemeMode(ThemeMode mode) => _themeViewModel.setThemeMode(mode);
  Future<void> setFontScale(double scale) => _themeViewModel.setFontScale(scale);

  void toggleNotifications(bool value) {
    notificationsEnabled = value;
    notifyListeners();
  }
}

class EmailGeneratorViewModel extends BaseScreenViewModel {
  EmailGeneratorViewModel(this._repository) {
    subjectController.addListener(notifyListeners);
    instructionsController.addListener(notifyListeners);
  }

  final AppRepository _repository;
  final TextEditingController subjectController = TextEditingController(text: 'Request for project update');
  final TextEditingController instructionsController = TextEditingController(
    text: 'Keep it professional, concise, and optimistic.',
  );

  String recipientType = 'Client';
  String purpose = 'Follow-up';
  String tone = 'Professional';
  String length = 'Medium';
  String language = 'English';
  String emojiLevel = 'None';
  bool isFavorite = false;

  String get previewTitle => subjectController.text.isEmpty ? 'Email preview' : subjectController.text;

  String get previewBody {
    return 'Recipient: $recipientType\nPurpose: $purpose\nTone: $tone\nLength: $length\nLanguage: $language\nEmoji: $emojiLevel\n\n${instructionsController.text}';
  }

  List<String> get recipientTypes => const ['Client', 'Lead', 'Team', 'Manager', 'Friend'];
  List<String> get purposes => const ['Follow-up', 'Proposal', 'Update', 'Invitation', 'Introduction'];
  List<String> get tones => const ['Professional', 'Friendly', 'Persuasive', 'Warm', 'Formal'];
  List<String> get lengths => const ['Short', 'Medium', 'Long'];
  List<String> get languages => const ['English', 'Urdu', 'Arabic', 'Spanish', 'French'];
  List<String> get emojiLevels => const ['None', 'Low', 'Medium', 'High'];

  void setRecipientType(String value) {
    recipientType = value;
    notifyListeners();
  }

  void setPurpose(String value) {
    purpose = value;
    notifyListeners();
  }

  void setTone(String value) {
    tone = value;
    notifyListeners();
  }

  void setLength(String value) {
    length = value;
    notifyListeners();
  }

  void setLanguage(String value) {
    language = value;
    notifyListeners();
  }

  void setEmojiLevel(String value) {
    emojiLevel = value;
    notifyListeners();
  }

  void regenerate() {
    notifyListeners();
  }

  void toggleFavorite() {
    isFavorite = !isFavorite;
    notifyListeners();
  }

  void clear() {
    subjectController.clear();
    instructionsController.clear();
    recipientType = 'Client';
    purpose = 'Follow-up';
    tone = 'Professional';
    length = 'Medium';
    language = 'English';
    emojiLevel = 'None';
    notifyListeners();
  }

  @override
  void dispose() {
    subjectController.dispose();
    instructionsController.dispose();
    super.dispose();
  }
}

class ReplyEmailViewModel extends BaseScreenViewModel {
  ReplyEmailViewModel() {
    emailController.addListener(notifyListeners);
    instructionsController.addListener(notifyListeners);
  }

  final TextEditingController emailController = TextEditingController(
    text: 'Hi, thanks for reaching out. I reviewed your update and will reply with notes shortly.',
  );
  final TextEditingController instructionsController = TextEditingController(
    text: 'Respond politely, keep momentum, and confirm next steps.',
  );

  String tone = 'Professional';
  String language = 'English';

  List<String> get tones => const ['Professional', 'Friendly', 'Polite', 'Assertive'];
  List<String> get languages => const ['English', 'Urdu', 'Arabic', 'Spanish'];

  String get preview => 'Original:\n${emailController.text}\n\nTone: $tone\nLanguage: $language\n\n${instructionsController.text}';

  void setTone(String value) {
    tone = value;
    notifyListeners();
  }

  void setLanguage(String value) {
    language = value;
    notifyListeners();
  }

  @override
  void dispose() {
    emailController.dispose();
    instructionsController.dispose();
    super.dispose();
  }
}

class EmailCustomizationViewModel extends BaseScreenViewModel {
  String tone = 'Professional';
  String length = 'Balanced';
  String language = 'English';
  String emoji = 'None';

  List<String> get tones => const ['Professional', 'Friendly', 'Warm', 'Confident'];
  List<String> get lengths => const ['Short', 'Balanced', 'Detailed'];
  List<String> get languages => const ['English', 'Urdu', 'Arabic', 'Spanish'];
  List<String> get emojiLevels => const ['None', 'Low', 'Medium', 'High'];

  void setTone(String value) {
    tone = value;
    notifyListeners();
  }

  void setLength(String value) {
    length = value;
    notifyListeners();
  }

  void setLanguage(String value) {
    language = value;
    notifyListeners();
  }

  void setEmoji(String value) {
    emoji = value;
    notifyListeners();
  }
}

class EmailTemplatesViewModel extends BaseScreenViewModel {
  EmailTemplatesViewModel(this._repository);

  final AppRepository _repository;
  String _selectedCategory = 'All';

  String get selectedCategory => _selectedCategory;
  List<String> get categories => const ['All', 'Business', 'Career', 'Marketing', 'Personal', 'Seasonal'];

  List<TemplateModel> get templates {
    return _repository.templates.where((template) {
      final matchesCategory = _selectedCategory == 'All' || template.category == _selectedCategory;
      final matchesSearch = searchQuery.isEmpty ||
          template.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          template.description.toLowerCase().contains(searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList(growable: false);
  }

  void setCategory(String value) {
    _selectedCategory = value;
    notifyListeners();
  }
}

class AIToolsViewModel extends BaseScreenViewModel {
  AIToolsViewModel(this._repository);

  final AppRepository _repository;

  List<TemplateModel> get tools {
    return _repository.aiTools.where((tool) {
      return searchQuery.isEmpty ||
          tool.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          tool.description.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList(growable: false);
  }
}

class EmailHistoryViewModel extends BaseScreenViewModel {
  EmailHistoryViewModel(this._repository);

  final AppRepository _repository;

  List<DraftModel> get drafts => _repository.recentDrafts;
}

class SmartEmailAnalyzerViewModel extends BaseScreenViewModel {
  SmartEmailAnalyzerViewModel(this._repository);

  final AppRepository _repository;

  List<StatCardModel> get summary => const [
        StatCardModel(title: 'Open tasks', value: '14', delta: '4 urgent', icon: Icons.task_alt_rounded, color: AppColors.primary),
        StatCardModel(title: 'Contacts', value: '38', delta: '12 new', icon: Icons.contacts_rounded, color: AppColors.accent),
        StatCardModel(title: 'Deadlines', value: '6', delta: '2 today', icon: Icons.event_rounded, color: AppColors.warning),
        StatCardModel(title: 'Replies', value: '82%', delta: '+7%', icon: Icons.trending_up_rounded, color: AppColors.success),
      ];

  List<ClientModel> get contacts => _repository.clients;
  List<TaskModel> get tasks => _repository.tasks;
  List<MeetingModel> get calendar => _repository.meetings;
  List<ImportantDateModel> get deadlines => _repository.importantDates;

  List<String> get suggestions => const [
        'Send a follow-up within 24 hours',
        'Prioritize two overdue messages',
        'Convert the draft into a shorter version',
        'Schedule a meeting reminder',
      ];
}

class FreelancerWorkspaceViewModel extends BaseScreenViewModel {
  FreelancerWorkspaceViewModel(this._repository);

  final AppRepository _repository;

  List<StatCardModel> get stats => const [
        StatCardModel(title: 'Revenue', value: '\$9.8k', delta: '+14%', icon: Icons.payments_rounded, color: AppColors.primary),
        StatCardModel(title: 'Clients', value: '11', delta: '3 active', icon: Icons.person_rounded, color: AppColors.accent),
        StatCardModel(title: 'Projects', value: '8', delta: '2 pending', icon: Icons.folder_rounded, color: AppColors.success),
        StatCardModel(title: 'Tasks', value: '24', delta: '6 urgent', icon: Icons.task_alt_rounded, color: AppColors.warning),
      ];

  List<ClientModel> get clients => _repository.clients;
  List<ProjectModel> get projects => _repository.projects;
  List<MessageModel> get messages => _repository.historyMessages;
  List<PaymentModel> get payments => _repository.payments;
  List<TaskModel> get tasks => _repository.tasks;
  List<MeetingModel> get meetings => _repository.meetings;
}

class ClientProfileViewModel extends BaseScreenViewModel {
  ClientProfileViewModel(this._repository);

  final AppRepository _repository;
  ClientModel get client => _repository.clients.first;
  List<MessageModel> get history => _repository.historyMessages;
  List<PaymentModel> get payments => _repository.payments;
  List<TaskModel> get tasks => _repository.tasks;
}

class ProjectDetailsViewModel extends BaseScreenViewModel {
  ProjectDetailsViewModel(this._repository);

  final AppRepository _repository;
  ProjectModel get project => _repository.projects.first;
  List<String> get requirements => const [
        'Brand-safe copy tone',
        'Three revision cycles',
        'Conversion-focused CTA',
        'Desktop and mobile validation',
      ];
  List<String> get milestones => const ['Discovery', 'Draft', 'Review', 'Delivery'];
}

class AICommunicationGeneratorViewModel extends BaseScreenViewModel {
  String format = 'Email';
  String tone = 'Professional';
  String platform = 'Email';

  List<String> get formats => const ['Email', 'WhatsApp', 'LinkedIn', 'Fiverr', 'Upwork', 'SMS'];
  List<String> get tones => const ['Professional', 'Friendly', 'Persuasive', 'Warm'];
  List<String> get platforms => const ['Email', 'WhatsApp', 'LinkedIn', 'Fiverr', 'Upwork', 'SMS'];

  String get preview => 'Format: $format\nTone: $tone\nPlatform: $platform';

  void setFormat(String value) {
    format = value;
    notifyListeners();
  }

  void setTone(String value) {
    tone = value;
    notifyListeners();
  }

  void setPlatform(String value) {
    platform = value;
    notifyListeners();
  }
}

class MessageHistoryViewModel extends BaseScreenViewModel {
  MessageHistoryViewModel(this._repository);

  final AppRepository _repository;
  String _selectedFilter = 'All';

  String get selectedFilter => _selectedFilter;
  List<String> get filters => const ['All', 'Pinned', 'Favorites', 'Recent'];

  List<MessageModel> get messages {
    return _repository.historyMessages.where((message) {
      final matchesSearch = searchQuery.isEmpty ||
          message.sender.toLowerCase().contains(searchQuery.toLowerCase()) ||
          message.subject.toLowerCase().contains(searchQuery.toLowerCase()) ||
          message.preview.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesFilter = _selectedFilter == 'All' ||
          (_selectedFilter == 'Pinned' && message.isPinned) ||
          (_selectedFilter == 'Favorites' && message.isPinned) ||
          _selectedFilter == 'Recent';
      return matchesSearch && matchesFilter;
    }).toList(growable: false);
  }

  void setFilter(String value) {
    if (_selectedFilter == value) return;
    _selectedFilter = value;
    notifyListeners();
  }
}

class SmartDashboardViewModel extends BaseScreenViewModel {
  SmartDashboardViewModel(this._repository);

  final AppRepository _repository;

  List<StatCardModel> get stats => const [
        StatCardModel(title: 'Revenue', value: '\$14.8k', delta: '+22%', icon: Icons.payments_rounded, color: AppColors.primary),
        StatCardModel(title: 'Deadlines', value: '5', delta: '2 today', icon: Icons.event_rounded, color: AppColors.warning),
        StatCardModel(title: 'Meetings', value: '8', delta: '3 upcoming', icon: Icons.calendar_month_rounded, color: AppColors.accent),
        StatCardModel(title: 'Follow-ups', value: '16', delta: '6 pending', icon: Icons.reply_all_rounded, color: AppColors.success),
      ];

  List<ProjectModel> get projects => _repository.projects;
  List<TaskModel> get tasks => _repository.tasks;
  List<PaymentModel> get payments => _repository.payments;
  List<MeetingModel> get meetings => _repository.meetings;
  List<ClientModel> get clients => _repository.clients;
}

class FollowUpSystemViewModel extends BaseScreenViewModel {
  FollowUpSystemViewModel(this._repository);

  final AppRepository _repository;

  List<String> get tabs => const ['Upcoming', 'Completed', 'Pending'];
  String selectedTab = 'Upcoming';

  void setTab(String value) {
    selectedTab = value;
    notifyListeners();
  }

  List<TaskModel> get reminders => _repository.tasks;
}

class LoveMessageGeneratorViewModel extends BaseScreenViewModel {
  LoveMessageGeneratorViewModel() {
    recipientController.addListener(notifyListeners);
    memoryController.addListener(notifyListeners);
  }

  final TextEditingController recipientController = TextEditingController(text: 'Ayesha');
  final TextEditingController memoryController = TextEditingController(text: 'Our coffee walk at sunset');
  String relationship = 'Partner';
  String occasion = 'Anniversary';
  String tone = 'Romantic';
  String length = 'Medium';
  String language = 'English';
  String emoji = 'Low';
  bool isFavorite = false;

  List<String> get relationships => const ['Partner', 'Spouse', 'Crush', 'Friend'];
  List<String> get occasions => const ['Anniversary', 'Birthday', 'Just Because', 'Valentine'];
  List<String> get tones => const ['Romantic', 'Deep', 'Cute', 'Soft'];
  List<String> get lengths => const ['Short', 'Medium', 'Long'];
  List<String> get languages => const ['English', 'Urdu', 'Arabic', 'Spanish'];
  List<String> get emojiLevels => const ['None', 'Low', 'Medium', 'High'];

  String get preview => 'Recipient: ${recipientController.text}\nMemory: ${memoryController.text}\nRelationship: $relationship\nOccasion: $occasion\nTone: $tone';

  void toggleFavorite() {
    isFavorite = !isFavorite;
    notifyListeners();
  }

  void setRelationship(String value) {
    relationship = value;
    notifyListeners();
  }

  void setOccasion(String value) {
    occasion = value;
    notifyListeners();
  }

  void setTone(String value) {
    tone = value;
    notifyListeners();
  }

  void setLength(String value) {
    length = value;
    notifyListeners();
  }

  void setLanguage(String value) {
    language = value;
    notifyListeners();
  }

  void setEmoji(String value) {
    emoji = value;
    notifyListeners();
  }

  @override
  void dispose() {
    recipientController.dispose();
    memoryController.dispose();
    super.dispose();
  }
}

class ValentineGeneratorViewModel extends BaseScreenViewModel {
  List<String> get categories => const ['Classic', 'Cute', 'Flirty', 'Elegant', 'Poetic', 'Funny'];
}

class GreetingGeneratorViewModel extends BaseScreenViewModel {
  List<String> get categories => const ['Birthday', 'Wedding', 'Anniversary', 'Graduation', 'New Job', 'Ramadan', 'Eid', 'Christmas', 'New Year', 'Mother\'s Day', 'Father\'s Day'];
}

class StylishMessageViewModel extends BaseScreenViewModel {
  String style = 'Unicode';
  String tone = 'Normal';

  List<String> get styles => const ['Unicode', 'Normal', 'Decorative', 'Minimal'];
  List<String> get tones => const ['Normal', 'Cute', 'Bold', 'Elegant'];

  String get preview => 'Style: $style\nTone: $tone';

  void setStyle(String value) {
    style = value;
    notifyListeners();
  }

  void setTone(String value) {
    tone = value;
    notifyListeners();
  }
}

class MessageGeneratorsViewModel extends BaseScreenViewModel {
  List<TemplateModel> get generators => const [
        TemplateModel(title: 'Friendship', category: 'Messages', description: 'Celebrate meaningful friendships.', icon: Icons.group_rounded, isFavorite: false),
        TemplateModel(title: 'Motivational', category: 'Messages', description: 'Encouraging messages and captions.', icon: Icons.trending_up_rounded, isFavorite: false),
        TemplateModel(title: 'Sorry', category: 'Messages', description: 'Apologies that sound genuine.', icon: Icons.sentiment_dissatisfied_rounded, isFavorite: false),
        TemplateModel(title: 'Proposal', category: 'Messages', description: 'Romantic proposal wording.', icon: Icons.favorite_rounded, isFavorite: false),
        TemplateModel(title: 'Pickup', category: 'Messages', description: 'Playful icebreakers and openers.', icon: Icons.tag_faces_rounded, isFavorite: false),
        TemplateModel(title: 'Funny', category: 'Messages', description: 'Light humor for chats and posts.', icon: Icons.emoji_emotions_rounded, isFavorite: false),
        TemplateModel(title: 'Compliment', category: 'Messages', description: 'Warm praise and appreciation.', icon: Icons.star_rounded, isFavorite: false),
        TemplateModel(title: 'Invitation', category: 'Messages', description: 'Invite people with a polished touch.', icon: Icons.mail_rounded, isFavorite: false),
        TemplateModel(title: 'Festival', category: 'Messages', description: 'Seasonal and cultural greetings.', icon: Icons.celebration_rounded, isFavorite: false),
        TemplateModel(title: 'Caption', category: 'Messages', description: 'Short captions for social posts.', icon: Icons.camera_alt_rounded, isFavorite: false),
        TemplateModel(title: 'Status', category: 'Messages', description: 'Clean status updates and bios.', icon: Icons.short_text_rounded, isFavorite: false),
        TemplateModel(title: 'Good Morning', category: 'Messages', description: 'Bright and gentle morning text.', icon: Icons.wb_sunny_rounded, isFavorite: false),
        TemplateModel(title: 'Good Night', category: 'Messages', description: 'Calm endings and sweet wishes.', icon: Icons.nightlight_rounded, isFavorite: false),
        TemplateModel(title: 'Breakup', category: 'Messages', description: 'Respectful and emotionally balanced text.', icon: Icons.close_rounded, isFavorite: false),
        TemplateModel(title: 'Appreciation', category: 'Messages', description: 'Meaningful gratitude messages.', icon: Icons.thumb_up_rounded, isFavorite: false),
      ];
}

class SavedImportantDatesViewModel extends BaseScreenViewModel {
  SavedImportantDatesViewModel(this._repository);

  final AppRepository _repository;
  List<ImportantDateModel> get dates => _repository.importantDates;
}

class ThankYouMessageViewModel extends BaseScreenViewModel {
  List<String> get tones => const ['Warm', 'Professional', 'Heartfelt', 'Short'];
}

class OtherMessageGeneratorsViewModel extends BaseScreenViewModel {
  List<String> get categories => const ['Friendship', 'Motivational', 'Sorry', 'Proposal', 'Pickup', 'Funny', 'Compliment', 'Invitation', 'Festival', 'Caption', 'Status', 'Good Morning', 'Good Night', 'Breakup', 'Appreciation'];
}

class MeetingRequestViewModel extends BaseScreenViewModel {
  List<String> get tones => const ['Professional', 'Friendly', 'Brief', 'Persuasive'];
}

class ImportantDatesViewModel extends BaseScreenViewModel {
  ImportantDatesViewModel(this._repository);

  final AppRepository _repository;
  List<ImportantDateModel> get dates => _repository.importantDates;
}

class TaskManagerViewModel extends BaseScreenViewModel {
  TaskManagerViewModel(this._repository);

  final AppRepository _repository;
  List<TaskModel> get tasks => _repository.tasks;
}

class GeneratorToolDetailViewModel extends BaseScreenViewModel {
  GeneratorToolDetailViewModel(this.toolTitle);

  final String toolTitle;

  String get preview => '$toolTitle preview output';
}
