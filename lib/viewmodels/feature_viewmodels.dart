import 'dart:async';

import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_languages.dart';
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

  List<String> get languages => AppLanguageOptions.shortNames;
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
  EmailGeneratorViewModel(this._repository, {DraftModel? initialDraft})
      : subjectController = TextEditingController(
          text: initialDraft?.preview ?? initialDraft?.subject ?? '',
        ),
        instructionsController = TextEditingController(
          text: '',
        ) {
    if (initialDraft != null) {
      recipientType = _safeSelection(initialDraft.recipient, recipientTypes, recipientType);
      isFavorite = initialDraft.isFavorite;
    }
    subjectController.addListener(notifyListeners);
  }

  final AppRepository _repository;
  final TextEditingController subjectController;
  final TextEditingController instructionsController;
  final SpeechToText _speech = SpeechToText();

  String recipientType = 'Client';
  String purpose = 'Follow-up';
  String tone = 'Professional';
  String length = 'Medium';
  String language = 'English';
  String emojiLevel = 'None';
  bool isFavorite = false;
  bool _speechInitialized = false;
  bool _speechAvailable = false;
  bool _isListening = false;
  bool _speechPermissionGranted = false;
  String _speechError = '';
  String _voiceSessionBaseText = '';
  String _voiceSessionTranscript = '';
  bool _disposed = false;
  String? _resolvedLocaleId;

  String get previewTitle {
    final prompt = subjectController.text.trim();
    if (prompt.isEmpty) return 'Generated email';
    final firstLine = prompt.split('\n').first.trim();
    return firstLine.length <= 48 ? firstLine : '${firstLine.substring(0, 45)}...';
  }

  String get previewBody {
    final prompt = subjectController.text.trim();
    final extra = instructionsController.text.trim();
    final content = prompt.isEmpty ? 'Start by describing the email you want to write.' : prompt;
    final suffix = extra.isEmpty ? '' : '\n\nAdditional notes:\n$extra';
    return 'Language: $language\nTone: $tone\nLength: $length\nEmoji: $emojiLevel\n\n$content$suffix';
  }

  List<String> get recipientTypes => const ['Client', 'Lead', 'Team', 'Manager', 'Friend', 'Teacher', 'Customer', 'Other'];
  List<String> get purposes => const ['Follow-up', 'Proposal', 'Update', 'Invitation', 'Introduction'];
  List<String> get tones => const ['Professional', 'Friendly', 'Persuasive', 'Warm', 'Formal'];
  List<String> get lengths => const ['Short', 'Medium', 'Long'];
  List<String> get languages => AppLanguageOptions.shortNames;
  List<String> get emojiLevels => const ['None', 'Low', 'Medium', 'High'];
  bool get speechAvailable => _speechAvailable;
  bool get isListening => _isListening;
  String get speechError => _speechError;
  bool get speechPermissionGranted => _speechPermissionGranted;

  String _safeSelection(String candidate, List<String> options, String fallback) {
    return options.contains(candidate) ? candidate : fallback;
  }

  String get speechLocaleId {
    switch (language.toLowerCase()) {
      case 'urdu':
        return 'ur_PK';
      case 'arabic':
        return 'ar_SA';
      case 'hindi':
        return 'hi_IN';
      case 'spanish':
        return 'es_ES';
      case 'french':
        return 'fr_FR';
      case 'german':
        return 'de_DE';
      case 'turkish':
        return 'tr_TR';
      case 'bengali':
        return 'bn_BD';
      default:
        return 'en_US';
    }
  }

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

  Future<bool> _ensureMicrophonePermission() async {
    final status = await Permission.microphone.status;
    if (status.isGranted) {
      _speechPermissionGranted = true;
      return true;
    }

    if (status.isDenied) {
      final requested = await Permission.microphone.request();
      _speechPermissionGranted = requested.isGranted;
      if (!_speechPermissionGranted) {
        _speechError = 'Microphone permission is required for voice input.';
      }
      notifyListeners();
      return _speechPermissionGranted;
    }

    if (status.isPermanentlyDenied || status.isRestricted) {
      _speechPermissionGranted = false;
      _speechError = 'Microphone permission is blocked. Opening app settings so you can allow it.';
      notifyListeners();
      await openAppSettings();
      return false;
    }

    _speechPermissionGranted = false;
    _speechError = 'Microphone permission is unavailable on this device.';
    notifyListeners();
    return false;
  }

  Future<void> initSpeech() async {
    if (_speechInitialized || _disposed) {
      return;
    }
    _speechInitialized = true;
    try {
      _speechAvailable = await _speech.initialize(
        debugLogging: true,
        options: <SpeechConfigOption>[
          SpeechToText.androidIntentLookup,
          SpeechToText.androidNoBluetooth,
        ],
        onStatus: (status) {
          if (_disposed) return;
          if (status == 'done' || status == 'notListening') {
            _isListening = false;
            notifyListeners();
          }
        },
        onError: (error) {
          if (_disposed) return;
          _speechError = error.errorMsg.contains('timeout')
              ? 'Speech timed out. Please tap the mic and start speaking a little faster.'
              : (error.errorMsg.isEmpty ? 'Voice input failed. Please try again.' : error.errorMsg);
          _isListening = false;
          notifyListeners();
        },
      );
      _speechPermissionGranted = await _speech.hasPermission;
      if (_speechAvailable) {
        final systemLocale = await _speech.systemLocale();
        final locales = await _speech.locales();
        final supportedLocaleIds = locales.map((locale) => locale.localeId).toSet();
        final preferredLocale = speechLocaleId;
        _resolvedLocaleId = supportedLocaleIds.contains(preferredLocale)
            ? preferredLocale
            : systemLocale != null && supportedLocaleIds.contains(systemLocale.localeId)
                ? systemLocale.localeId
                : supportedLocaleIds.contains('en_US')
                    ? 'en_US'
                    : supportedLocaleIds.isNotEmpty
                        ? supportedLocaleIds.first
                        : null;
      }
      if (!_speechAvailable) {
        _speechInitialized = false;
      }
      notifyListeners();
    } catch (_) {
      if (_disposed) return;
      _speechInitialized = false;
      _speechAvailable = false;
      _speechError = 'Speech input is unavailable on this device.';
      notifyListeners();
    }
  }

  Future<void> toggleSpeechInput() async {
    if (_disposed) return;
    _speechError = '';
    final hasMicrophonePermission = await _ensureMicrophonePermission();
    if (!hasMicrophonePermission) {
      return;
    }
    if (!_speechInitialized) {
      await initSpeech();
    }
    if (!_speechAvailable) {
      _speechError = _speechPermissionGranted
          ? 'Speech recognition is unavailable on this device.'
          : 'Microphone permission is missing. Please allow it in app settings.';
      notifyListeners();
      return;
    }

    _speechPermissionGranted = await _speech.hasPermission;
    if (!_speechPermissionGranted) {
      _speechError = 'Microphone permission is missing. Please allow it in app settings.';
      notifyListeners();
      return;
    }

    if (_isListening) {
      await _speech.stop();
      _isListening = false;
      notifyListeners();
      return;
    }

    _speechError = '';
    _voiceSessionBaseText = subjectController.text.trim();
    _voiceSessionTranscript = '';
    await _speech.cancel();
    await _speech.listen(
      onResult: (result) {
        if (_disposed) return;
        final transcript = result.recognizedWords.trim();
        if (transcript.isNotEmpty) {
          if (_voiceSessionTranscript.isEmpty) {
            _voiceSessionTranscript = transcript;
          } else if (transcript.startsWith(_voiceSessionTranscript)) {
            _voiceSessionTranscript = transcript;
          } else if (!_voiceSessionTranscript.endsWith(transcript)) {
            _voiceSessionTranscript = '$_voiceSessionTranscript $transcript'.trim();
          }
        }
        if (_voiceSessionTranscript.isEmpty) {
          if (result.finalResult) {
            _isListening = false;
            notifyListeners();
          }
          return;
        }
        final merged = _voiceSessionBaseText.isEmpty
            ? _voiceSessionTranscript
            : '$_voiceSessionBaseText $_voiceSessionTranscript'.trim();
        subjectController.value = subjectController.value.copyWith(
          text: merged,
          selection: TextSelection.collapsed(offset: merged.length),
          composing: TextRange.empty,
        );
        if (result.finalResult) {
          _voiceSessionBaseText = merged;
          _isListening = false;
          notifyListeners();
        }
      },
      listenOptions: SpeechListenOptions(
        localeId: _resolvedLocaleId ?? speechLocaleId,
        listenMode: ListenMode.dictation,
        partialResults: true,
        cancelOnError: true,
        listenFor: const Duration(seconds: 60),
        pauseFor: const Duration(seconds: 6),
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 350));
    _isListening = _speech.isListening;
    if (!_isListening && _speechError.isEmpty) {
      final pluginError = _speech.lastError?.errorMsg ?? '';
      _speechError = pluginError.isNotEmpty
          ? pluginError
          : 'Voice input could not start on this device. Please check microphone and speech services.';
    }
    notifyListeners();
  }

  void regenerate() {
    notifyListeners();
  }

  Future<void> saveDraft() {
    return _repository.addDraft(
      subject: previewTitle,
      recipient: recipientType,
      preview: previewBody,
      favorite: isFavorite,
    );
  }

  void toggleFavorite() {
    isFavorite = !isFavorite;
    notifyListeners();
  }

  void clear() {
    unawaited(_speech.stop());
    _isListening = false;
    subjectController.clear();
    instructionsController.clear();
    recipientType = 'Client';
    purpose = 'Follow-up';
    tone = 'Professional';
    length = 'Medium';
    language = 'English';
    emojiLevel = 'None';
    isFavorite = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    unawaited(_speech.stop());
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
  List<String> get languages => AppLanguageOptions.shortNames;

  String get preview => 'Original:\n${emailController.text}\n\nTone: $tone\nLanguage: $language\n\n${instructionsController.text}';

  Future<void> saveToHistory(AppRepository repository) {
    return repository.addHistoryMessage(
      sender: 'Reply Draft',
      channel: 'Email',
      subject: 'Generated reply',
      preview: preview,
      time: 'Just now',
      pinned: false,
    );
  }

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
  List<String> get languages => AppLanguageOptions.shortNames;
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
  String _selectedCategory = 'All';

  String get selectedCategory => _selectedCategory;

  List<String> get categories => const ['All', 'Email', 'Reply', 'Formal', 'Social'];

  List<TemplateModel> get tools {
    return _repository.aiTools.where((tool) {
      final matchesCategory = _selectedCategory == 'All' || _matchesCategory(tool, _selectedCategory);
      final matchesSearch = searchQuery.isEmpty ||
          tool.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          tool.description.toLowerCase().contains(searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList(growable: false);
  }

  List<TemplateModel> get featuredTools {
    const featuredTitles = ['Create Cold Email', 'Rewrite', 'Improve Writing', 'Smart Reply'];
    final featured = tools.where((tool) => featuredTitles.contains(tool.title)).toList(growable: false);
    return featured.take(2).toList(growable: false);
  }

  Map<String, List<TemplateModel>> get groupedTools {
    final groups = <String, List<TemplateModel>>{
      'Email Writing': [],
      'Replies & Follow-ups': [],
      'Tone & Polish': [],
    };

    for (final tool in tools) {
      if (_isEmailWriting(tool)) {
        groups['Email Writing']!.add(tool);
      } else if (_isReplyTool(tool)) {
        groups['Replies & Follow-ups']!.add(tool);
      } else {
        groups['Tone & Polish']!.add(tool);
      }
    }

    return groups;
  }

  void setCategory(String value) {
    _selectedCategory = value;
    notifyListeners();
  }

  bool _matchesCategory(TemplateModel tool, String category) {
    switch (category) {
      case 'Email':
        return _isEmailWriting(tool);
      case 'Reply':
        return _isReplyTool(tool);
      case 'Formal':
        return _isFormalTool(tool);
      case 'Social':
        return _isSocialTool(tool);
      default:
        return true;
    }
  }

  bool _isEmailWriting(TemplateModel tool) {
    final title = tool.title.toLowerCase();
    return title.contains('cold email') || title.contains('subject') || title.contains('newsletter') || title.contains('email');
  }

  bool _isReplyTool(TemplateModel tool) {
    final title = tool.title.toLowerCase();
    return title.contains('reply') || title.contains('follow-up') || title.contains('questions') || title.contains('meeting');
  }

  bool _isFormalTool(TemplateModel tool) {
    final title = tool.title.toLowerCase();
    return title.contains('grammar') || title.contains('improve') || title.contains('rewrite') || title.contains('shorten') || title.contains('expand');
  }

  bool _isSocialTool(TemplateModel tool) {
    final title = tool.title.toLowerCase();
    return title.contains('translate') || title.contains('summarize');
  }
}

class EmailHistoryViewModel extends BaseScreenViewModel {
  EmailHistoryViewModel(this._repository);

  final AppRepository _repository;

  List<DraftModel> get drafts {
    return _repository.recentDrafts.where((draft) {
      return searchQuery.isEmpty ||
          draft.subject.toLowerCase().contains(searchQuery.toLowerCase()) ||
          draft.recipient.toLowerCase().contains(searchQuery.toLowerCase()) ||
          draft.preview.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList(growable: false);
  }

  Future<void> deleteDraft(DraftModel draft) => _repository.deleteDraft(draft);

  Future<void> saveDraft(DraftModel draft) => _repository.addDraft(
        subject: draft.subject,
        recipient: draft.recipient,
        preview: draft.preview,
        favorite: draft.isFavorite,
      );
}

class HistoryDetailViewModel extends BaseScreenViewModel {
  HistoryDetailViewModel(this.message);

  final MessageModel message;

  String tone = 'Professional';
  String length = 'Medium';
  String emoji = 'None';

  List<String> get tones => const ['Professional', 'Friendly', 'Formal', 'Persuasive', 'Warm'];
  List<String> get lengths => const ['Short', 'Medium', 'Long'];
  List<String> get emojiLevels => const ['None', 'Low', 'Medium', 'High'];

  String get originalBody => _sanitizeBody(message.preview);

  String _recipientName() {
    final sender = message.sender.toLowerCase();
    if (sender.contains('horizon')) return 'Sarah Khan';
    if (sender.contains('apex')) return 'Amina Shah';
    if (sender.contains('studio')) return 'John Carter';
    if (sender.contains('solutions')) return 'Emily Watson';
    if (sender.contains('manager')) return 'David Miller';
    return 'Alex Johnson';
  }

  String _signatureName() {
    final sender = message.sender.toLowerCase();
    if (sender.contains('manager') || sender.contains('lead')) return 'Ayesha Khan';
    if (sender.contains('client')) return 'Ali Raza';
    if (sender.contains('studio')) return 'Muhammad Hamza';
    return 'Sara Malik';
  }

  String get modifiedBody {
    return [
      'Subject: ${message.subject}',
      '',
      'Hi ${_recipientName()},',
      '',
      originalBody,
      '',
      'Best regards,',
      _signatureName(),
    ].join('\n');
  }

  String _sanitizeBody(String input) {
    final filteredLines = input
        .split('\n')
        .where((line) {
          final trimmed = line.trim();
          if (trimmed.isEmpty) return true;
          final normalized = trimmed.toLowerCase();
          if (normalized.startsWith('language:')) return false;
          if (normalized.startsWith('tone:')) return false;
          if (normalized.startsWith('length:')) return false;
          if (normalized.startsWith('emoji:')) return false;
          if (normalized == 'start by describing the email you want to write.') return false;
          return true;
        })
        .toList(growable: false);

    final cleaned = filteredLines.join('\n').replaceAll(RegExp(r'\n{3,}'), '\n\n').trim();
    return cleaned;
  }

  DraftModel toDraft() {
    return DraftModel(
      subject: message.subject,
      recipient: message.sender,
      preview: modifiedBody,
      timeAgo: message.time,
      isFavorite: message.isPinned,
    );
  }

  void setTone(String value) {
    tone = value;
    notifyListeners();
  }

  void setLength(String value) {
    length = value;
    notifyListeners();
  }

  void setEmoji(String value) {
    emoji = value;
    notifyListeners();
  }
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
  List<String> get languages => AppLanguageOptions.shortNames;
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
  GeneratorToolDetailViewModel(this.toolTitle)
      : promptController = TextEditingController(text: _defaultPrompt(toolTitle)),
        notesController = TextEditingController(text: _defaultNotes(toolTitle)) {
    promptController.addListener(notifyListeners);
    notesController.addListener(notifyListeners);
  }

  final String toolTitle;
  final TextEditingController promptController;
  final TextEditingController notesController;

  String outputLanguage = 'English';
  String tone = 'Professional';
  String length = 'Medium';
  String audience = 'Client';
  String _generatedPreview = '';
  bool isFavorite = false;

  static String _defaultPrompt(String title) {
    switch (title.toLowerCase()) {
      case 'create cold email':
        return 'Write a concise cold outreach email for a potential client.';
      case 'grammar fix':
        return 'Fix grammar, punctuation, and clarity while keeping the meaning intact.';
      case 'rewrite':
        return 'Rewrite this email in a more polished, clear, and engaging way.';
      case 'improve writing':
        return 'Improve tone, flow, and confidence without changing the core message.';
      case 'subject generator':
        return 'Generate five compelling subject lines for the following email.';
      case 'summarize':
        return 'Summarize the main points in 3-5 concise bullets.';
      case 'translate':
        return 'Translate this text while preserving tone and intent.';
      case 'questions generator':
        return 'Create helpful follow-up questions based on this message.';
      case 'expand':
        return 'Expand the short message into a more detailed response.';
      case 'shorten':
        return 'Shorten this message while preserving the important information.';
      default:
        return 'Describe what you want to generate.';
    }
  }

  static String _defaultNotes(String title) {
    switch (title.toLowerCase()) {
      case 'create cold email':
        return 'Keep it value-driven, confident, and concise.';
      case 'grammar fix':
        return 'Preserve the original tone and meaning.';
      case 'rewrite':
        return 'Make it smoother without sounding robotic.';
      case 'improve writing':
        return 'Use a polished professional tone.';
      case 'subject generator':
        return 'Aim for curiosity and relevance.';
      case 'summarize':
        return 'Focus on key takeaways and action items.';
      case 'translate':
        return 'Make it sound natural in the target language.';
      case 'questions generator':
        return 'Ask smart questions that move the conversation forward.';
      case 'expand':
        return 'Add context and specificity where helpful.';
      case 'shorten':
        return 'Trim repetition and keep the core message.';
      default:
        return 'Frontend-only generator preview.';
    }
  }

  String get preview {
    return _generatedPreview.isEmpty ? _buildPreview() : _generatedPreview;
  }

  String get heroLine {
    switch (toolTitle.toLowerCase()) {
      case 'create cold email':
        return 'Build a sharp outreach draft in seconds';
      case 'grammar fix':
        return 'Clean up grammar and polish the flow';
      case 'rewrite':
        return 'Rewrite with better clarity and tone';
      case 'improve writing':
        return 'Turn rough copy into polished writing';
      case 'subject generator':
        return 'Generate attention-worthy subject lines';
      case 'summarize':
        return 'Turn long text into clear highlights';
      case 'translate':
        return 'Translate naturally while preserving intent';
      case 'questions generator':
        return 'Create smart follow-up questions';
      case 'expand':
        return 'Add detail without losing clarity';
      case 'shorten':
        return 'Trim the text to the essentials';
      default:
        return 'A focused writing tool with premium controls';
    }
  }

  IconData get toolIcon {
    switch (toolTitle.toLowerCase()) {
      case 'create cold email':
        return Icons.local_fire_department_rounded;
      case 'grammar fix':
        return Icons.spellcheck_rounded;
      case 'rewrite':
        return Icons.edit_rounded;
      case 'improve writing':
        return Icons.auto_awesome_mosaic_rounded;
      case 'subject generator':
        return Icons.subject_rounded;
      case 'summarize':
        return Icons.summarize_rounded;
      case 'translate':
        return Icons.translate_rounded;
      case 'questions generator':
        return Icons.question_answer_rounded;
      case 'expand':
        return Icons.open_in_full_rounded;
      case 'shorten':
        return Icons.minimize_rounded;
      default:
        return Icons.auto_fix_high_rounded;
    }
  }

  List<String> get tones => const ['Professional', 'Friendly', 'Formal', 'Persuasive', 'Warm'];
  List<String> get lengths => const ['Short', 'Medium', 'Long'];
  List<String> get audiences => const ['Client', 'Manager', 'Team', 'Friend', 'Customer'];
  List<String> get languages => AppLanguageOptions.shortNames;

  String _buildPreview() {
    final prompt = promptController.text.trim();
    final notes = notesController.text.trim();
    return [
      '$toolTitle',
      'Language: $outputLanguage',
      'Tone: $tone',
      'Length: $length',
      'Audience: $audience',
      '',
      prompt.isEmpty ? 'Enter a prompt to generate a preview.' : prompt,
      if (notes.isNotEmpty) ...['', 'Notes:', notes],
    ].join('\n');
  }

  void setLanguage(String value) {
    outputLanguage = value;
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

  void setAudience(String value) {
    audience = value;
    notifyListeners();
  }

  void generate() {
    _generatedPreview = _buildPreview();
    notifyListeners();
  }

  void clear() {
    promptController
      ..clear()
      ..text = _defaultPrompt(toolTitle);
    notesController
      ..clear()
      ..text = _defaultNotes(toolTitle);
    outputLanguage = 'English';
    tone = 'Professional';
    length = 'Medium';
    audience = 'Client';
    _generatedPreview = '';
    notifyListeners();
  }

  void toggleFavorite() {
    isFavorite = !isFavorite;
    notifyListeners();
  }

  @override
  void dispose() {
    promptController.dispose();
    notesController.dispose();
    super.dispose();
  }
}
