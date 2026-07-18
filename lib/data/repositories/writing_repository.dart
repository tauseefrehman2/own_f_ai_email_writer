import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../models/app_card_models.dart';
import '../../models/app_entity_models.dart';

class WritingRepository extends ChangeNotifier {
  WritingRepository()
      : _favoriteTemplateKeys = <String>{
          'Business',
          'Follow-up',
          'Thank You',
          'Cover Letter',
          'Birthday Wishes',
        },
        _favoriteDraftKeys = <String>{
          'Partnership follow-up||Acme Studio',
          'Proposal acceptance||Horizon LLC',
        },
        _favoriteToolKeys = <String>{},
        _recentDrafts = <DraftModel>[
          const DraftModel(
            subject: 'Partnership follow-up',
            recipient: 'Acme Studio',
            preview: 'Thanks for the quick call earlier. I wanted to recap our next steps and the timeline we discussed...',
            timeAgo: '12 min ago',
            isFavorite: true,
          ),
          const DraftModel(
            subject: 'Cold outreach for design audit',
            recipient: 'Marketing Lead',
            preview: 'I reviewed your landing page and noticed a few opportunities to improve conversion and clarity...',
            timeAgo: '1 hr ago',
            isFavorite: false,
          ),
          const DraftModel(
            subject: 'Proposal acceptance',
            recipient: 'Horizon LLC',
            preview: 'I\'m excited to confirm we can start on Monday. Attached is the final scope and milestone timeline...',
            timeAgo: '3 hrs ago',
            isFavorite: true,
          ),
        ],
        _templates = <TemplateModel>[
          const TemplateModel(
            title: 'Business',
            category: 'Business',
            description: 'Formal business updates, proposals, and follow-ups.',
            icon: Icons.business_center_rounded,
            isFavorite: true,
          ),
          const TemplateModel(
            title: 'Job Application',
            category: 'Career',
            description: 'Applications, cover notes, and interview follow-ups.',
            icon: Icons.badge_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Cover Letter',
            category: 'Career',
            description: 'Role-specific letters with a strong opening.',
            icon: Icons.description_rounded,
            isFavorite: true,
          ),
          const TemplateModel(
            title: 'Cold Email',
            category: 'Marketing',
            description: 'High-converting outreach for prospects and leads.',
            icon: Icons.campaign_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Follow-up',
            category: 'Business',
            description: 'Polite reminders after meetings or proposals.',
            icon: Icons.alarm_on_rounded,
            isFavorite: true,
          ),
          const TemplateModel(
            title: 'Thank You',
            category: 'Personal',
            description: 'Appreciation messages for meetings and gifts.',
            icon: Icons.volunteer_activism_rounded,
            isFavorite: true,
          ),
          const TemplateModel(
            title: 'Apology',
            category: 'Personal',
            description: 'Sincere and balanced apology drafts.',
            icon: Icons.sentiment_satisfied_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Meeting Request',
            category: 'Business',
            description: 'Invite prospects and colleagues to connect.',
            icon: Icons.event_available_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Holiday Greetings',
            category: 'Seasonal',
            description: 'Professional seasonal greeting messages.',
            icon: Icons.verified_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Birthday Wishes',
            category: 'Personal',
            description: 'Friendly and thoughtful birthday messages.',
            icon: Icons.cake_rounded,
            isFavorite: true,
          ),
          const TemplateModel(
            title: 'Family Invitation',
            category: 'Personal',
            description: 'Warm invitation text for family events.',
            icon: Icons.family_restroom_rounded,
            isFavorite: false,
          ),
        ],
        _aiTools = <TemplateModel>[
          const TemplateModel(
            title: 'Create Cold Email',
            category: 'Sales',
            description: 'Build a polished outreach email from scratch.',
            icon: Icons.local_fire_department_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Newsletter Draft',
            category: 'Marketing',
            description: 'Create a clean email newsletter with clear sections.',
            icon: Icons.newspaper_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Formal Inquiry',
            category: 'Business',
            description: 'Write formal requests, updates, and professional inquiries.',
            icon: Icons.business_center_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Newsletter Email',
            category: 'Marketing',
            description: 'Draft engaging newsletter emails with a clear structure.',
            icon: Icons.mail_lock_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Business Update Email',
            category: 'Business',
            description: 'Share concise project updates and progress professionally.',
            icon: Icons.campaign_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Grammar Fix',
            category: 'Editing',
            description: 'Polish grammar, clarity, and structure.',
            icon: Icons.spellcheck_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Rewrite',
            category: 'Editing',
            description: 'Retain meaning while improving flow.',
            icon: Icons.edit_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Improve Writing',
            category: 'Editing',
            description: 'Enhance style, tone, and confidence.',
            icon: Icons.auto_awesome_mosaic_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Subject Generator',
            category: 'Inbox',
            description: 'Generate high-CTR subject lines.',
            icon: Icons.subject_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Smart Reply',
            category: 'Reply',
            description: 'Generate clear responses to incoming emails and chats.',
            icon: Icons.reply_all_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Partnership Follow-up',
            category: 'Reply',
            description: 'Send a confident follow-up after proposals or meetings.',
            icon: Icons.handshake_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Summarize',
            category: 'Productivity',
            description: 'Condense long content into clear highlights.',
            icon: Icons.summarize_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Translate',
            category: 'Language',
            description: 'Translate while preserving tone and intent.',
            icon: Icons.translate_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Questions Generator',
            category: 'Research',
            description: 'Create follow-up questions and prompts.',
            icon: Icons.question_answer_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Expand',
            category: 'Editing',
            description: 'Add detail without losing clarity.',
            icon: Icons.open_in_full_rounded,
            isFavorite: false,
          ),
          const TemplateModel(
            title: 'Shorten',
            category: 'Editing',
            description: 'Trim long text to the essentials.',
            icon: Icons.minimize_rounded,
            isFavorite: false,
          ),
        ],
        _recentPrompts = const <PromptModel>[
          PromptModel(
            title: 'Friendly tone',
            prompt: 'Write a concise and warm reply that confirms the timeline and next steps.',
          ),
          PromptModel(
            title: 'Urgent follow-up',
            prompt: 'Create a respectful follow-up asking for an update without sounding pushy.',
          ),
          PromptModel(
            title: 'Sales outreach',
            prompt: 'Draft an email that highlights value, keeps it short, and ends with a clear CTA.',
          ),
        ],
        _historyMessages = <MessageModel>[
          const MessageModel(
            sender: 'Horizon LLC',
            channel: 'Email',
            subject: 'Project kickoff alignment',
            preview: 'I have attached the kickoff agenda and would love your final input before the meeting...',
            time: 'Today, 9:40 AM',
            isPinned: true,
          ),
          const MessageModel(
            sender: 'Sarah Khan',
            channel: 'WhatsApp',
            subject: 'Quick update',
            preview: 'Just checking whether you had a chance to review the revised scope document.',
            time: 'Yesterday',
            isPinned: false,
          ),
          const MessageModel(
            sender: 'Apex Solutions',
            channel: 'LinkedIn',
            subject: 'Intro message',
            preview: 'Would you be open to a short call next week to explore a collaboration?',
            time: '2 days ago',
            isPinned: true,
          ),
        ] {
    _seedFavorites();
  }

  static const String _favoriteTemplatesKey = 'favorite_templates';
  static const String _favoriteDraftsKey = 'favorite_drafts';
  static const String _favoriteToolsKey = 'favorite_tools';
  static const String _recentDraftsKey = 'recent_drafts';
  static const String _historyMessagesKey = 'history_messages';

  final Set<String> _favoriteTemplateKeys;
  final Set<String> _favoriteDraftKeys;
  final Set<String> _favoriteToolKeys;

  final List<DraftModel> _recentDrafts;
  final List<TemplateModel> _templates;
  final List<TemplateModel> _aiTools;
  final List<PromptModel> _recentPrompts;
  final List<MessageModel> _historyMessages;

  bool _isLoaded = false;

  bool get isLoaded => _isLoaded;

  List<ActionCardModel> get homeActions => [
        const ActionCardModel(
          title: 'Create Email',
          subtitle: 'Compose polished emails quickly',
          icon: Icons.edit_note_rounded,
          route: AppRoutes.emailGenerator,
          gradientStart: AppColors.primary,
          gradientEnd: AppColors.accent,
        ),
        const ActionCardModel(
          title: 'Reply Email',
          subtitle: 'Craft replies with the right tone',
          icon: Icons.reply_rounded,
          route: AppRoutes.replyEmail,
          gradientStart: Color(0xFF198D61),
          gradientEnd: Color(0xFF77D9A8),
        ),
        const ActionCardModel(
          title: 'Templates',
          subtitle: 'Browse ready-to-use formats',
          icon: Icons.layers_rounded,
          route: AppRoutes.emailTemplates,
          gradientStart: Color(0xFF0F8D64),
          gradientEnd: Color(0xFF30C67C),
        ),
        const ActionCardModel(
          title: 'AI Tools',
          subtitle: 'Open writing utilities',
          icon: Icons.auto_fix_high_rounded,
          route: AppRoutes.aiTools,
          gradientStart: Color(0xFF16784D),
          gradientEnd: Color(0xFF42DB8D),
        ),
        const ActionCardModel(
          title: 'History',
          subtitle: 'Review saved drafts',
          icon: Icons.restore_rounded,
          route: AppRoutes.history,
          gradientStart: Color(0xFF1D6A48),
          gradientEnd: Color(0xFF94E8B9),
        ),
        const ActionCardModel(
          title: 'Workspace',
          subtitle: 'Jump into client work',
          icon: Icons.dashboard_customize_rounded,
          route: AppRoutes.workspace,
          gradientStart: Color(0xFF245B43),
          gradientEnd: Color(0xFF4CCB8A),
        ),
      ];

  DraftModel buildTemplateDraft(TemplateModel template) {
    return DraftModel(
      subject: template.title,
      recipient: 'Client',
      preview: buildTemplateEmailBody(template),
      timeAgo: 'Template',
      isFavorite: template.isFavorite,
    );
  }

  String buildTemplateEmailBody(TemplateModel template) {
    switch (template.title.toLowerCase()) {
      case 'business':
        return '''
Subject: Business Update

Hi ( -- ),

I hope you are doing well. I wanted to share a quick update regarding ( -- ) and align on the next steps.

The current status is ( -- ), and the remaining item that needs attention is ( -- ).

If everything looks good to you, I would be happy to move ahead with the next phase.

Best regards,
( -- )
''';
      case 'job application':
        return '''
Subject: Job Application for ( -- )

Dear ( -- ),

I hope you are doing well. I am writing to express my interest in the ( -- ) position at ( -- ).

My background in ( -- ) and my experience with ( -- ) make me confident that I can add value to your team.

Please find my application attached. I would appreciate the opportunity to discuss my background further.

Sincerely,
( -- )
''';
      case 'cover letter':
        return '''
Subject: Cover Letter for ( -- )

Dear Hiring Manager,

I am excited to apply for the ( -- ) role at ( -- ). I have experience in ( -- ) and a strong interest in contributing to meaningful work.

I believe my skills in ( -- ) and ( -- ) would allow me to make a positive impact on your team.

Thank you for considering my application. I look forward to the opportunity to speak with you.

Best regards,
( -- )
''';
      case 'cold email':
        return '''
Subject: Quick introduction

Hi ( -- ),

I hope you are doing well. I wanted to reach out because I noticed ( -- ) and thought there may be an opportunity to help with ( -- ).

I work with ( -- ) to deliver ( -- ), and I would be happy to share a few ideas that may be useful.

If you are open to it, I would love to connect briefly and learn more about your goals.

Best,
( -- )
''';
      case 'follow-up':
        return '''
Subject: Following up on ( -- )

Hi ( -- ),

I hope all is well. I wanted to follow up on our previous conversation about ( -- ).

Just checking whether you had a chance to review the details I shared. If anything is unclear, I would be happy to provide more information.

I look forward to hearing from you.

Best regards,
( -- )
''';
      case 'thank you':
        return '''
Subject: Thank you

Hi ( -- ),

Thank you so much for ( -- ). I really appreciate your support and the time you took to help with ( -- ).

Your kindness made a meaningful difference, and I am truly grateful.

Warm regards,
( -- )
''';
      case 'apology':
        return '''
Subject: Sincere apology

Hi ( -- ),

I want to sincerely apologize for ( -- ). I understand the impact this may have caused, and I take full responsibility.

I am already working on ( -- ) so we can move forward smoothly.

Thank you for your patience and understanding.

Regards,
( -- )
''';
      case 'meeting request':
        return '''
Subject: Meeting request

Hi ( -- ),

I hope you're doing well. I would like to request a meeting to discuss ( -- ) and align on the next steps.

Would you be available on ( -- ) at ( -- )? If not, I can adjust to a time that works best for you.

Looking forward to your reply.

Best,
( -- )
''';
      case 'holiday greetings':
        return '''
Subject: Holiday greetings

Hi ( -- ),

Wishing you and your team a joyful and peaceful holiday season.

Thank you for your continued support and collaboration throughout the year. I hope the coming days bring you happiness, rest, and success.

Warm wishes,
( -- )
''';
      case 'birthday wishes':
        return '''
Subject: Happy Birthday

Hi ( -- ),

Happy Birthday! I hope your day is filled with joy, love, and plenty of wonderful memories.

You deserve an amazing celebration and an even better year ahead.

Best wishes,
( -- )
''';
      case 'family invitation':
        return '''
Subject: Family invitation

Hi ( -- ),

We would love to invite you and your family to ( -- ) on ( -- ) at ( -- ).

It would mean a lot to us to celebrate together and spend some quality time as a family.

Please let us know if you can make it.

Warmly,
( -- )
''';
      default:
        return '''
Subject: ${template.title}

Hi ( -- ),

${template.description}

I wanted to share this update and invite you to review the next step for ( -- ).

Best regards,
( -- )
''';
    }
  }

  void _seedFavorites() {
    _favoriteTemplateKeys.addAll(_templates.where((template) => template.isFavorite).map((template) => template.title));
    _favoriteDraftKeys.addAll(_recentDrafts.where((draft) => draft.isFavorite).map(_draftKey));
  }

  String _draftKey(DraftModel model) => '${model.subject}||${model.recipient}';
  String _toolKey(TemplateModel model) => model.title;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();

    final templateFavorites = prefs.getStringList(_favoriteTemplatesKey);
    if (templateFavorites != null && templateFavorites.isNotEmpty) {
      _favoriteTemplateKeys
        ..clear()
        ..addAll(templateFavorites);
    }

    final draftFavorites = prefs.getStringList(_favoriteDraftsKey);
    if (draftFavorites != null && draftFavorites.isNotEmpty) {
      _favoriteDraftKeys
        ..clear()
        ..addAll(draftFavorites);
    }

    final toolFavorites = prefs.getStringList(_favoriteToolsKey);
    if (toolFavorites != null && toolFavorites.isNotEmpty) {
      _favoriteToolKeys
        ..clear()
        ..addAll(toolFavorites);
    }

    final storedDrafts = prefs.getStringList(_recentDraftsKey);
    if (storedDrafts != null && storedDrafts.isNotEmpty) {
      _recentDrafts
        ..clear()
        ..addAll(storedDrafts.map(_draftFromJson));
    }

    final storedHistory = prefs.getStringList(_historyMessagesKey);
    if (storedHistory != null && storedHistory.isNotEmpty) {
      _historyMessages
        ..clear()
        ..addAll(storedHistory.map(_messageFromJson));
    }

    _isLoaded = true;
    notifyListeners();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_favoriteTemplatesKey, _favoriteTemplateKeys.toList(growable: false));
    await prefs.setStringList(_favoriteDraftsKey, _favoriteDraftKeys.toList(growable: false));
    await prefs.setStringList(_favoriteToolsKey, _favoriteToolKeys.toList(growable: false));
    await prefs.setStringList(_recentDraftsKey, _recentDrafts.map(_draftToJson).toList(growable: false));
    await prefs.setStringList(_historyMessagesKey, _historyMessages.map(_messageToJson).toList(growable: false));
  }

  List<TemplateModel> get templates => List.unmodifiable(_templates);
  List<TemplateModel> get aiTools => List.unmodifiable(_aiTools);
  List<PromptModel> get recentPrompts => List.unmodifiable(_recentPrompts);
  List<DraftModel> get recentDrafts => List.unmodifiable(_recentDrafts);
  List<MessageModel> get historyMessages => List.unmodifiable(_historyMessages);

  List<TemplateModel> get favoriteTemplates => _templates.where(isTemplateFavorite).toList(growable: false);

  bool isTemplateFavorite(TemplateModel model) => _favoriteTemplateKeys.contains(model.title);
  bool isDraftFavorite(DraftModel model) => _favoriteDraftKeys.contains(_draftKey(model));
  bool isToolFavorite(TemplateModel model) => _favoriteToolKeys.contains(_toolKey(model));
  bool isToolFavoriteByTitle(String title) => _favoriteToolKeys.contains(title);

  void toggleTemplateFavorite(TemplateModel model) {
    final key = model.title;
    if (!_favoriteTemplateKeys.add(key)) {
      _favoriteTemplateKeys.remove(key);
    }
    _persist();
    notifyListeners();
  }

  void toggleDraftFavorite(DraftModel model) {
    final key = _draftKey(model);
    if (!_favoriteDraftKeys.add(key)) {
      _favoriteDraftKeys.remove(key);
    }
    _persist();
    notifyListeners();
  }

  void toggleToolFavorite(TemplateModel model) {
    final key = _toolKey(model);
    if (!_favoriteToolKeys.add(key)) {
      _favoriteToolKeys.remove(key);
    }
    _persist();
    notifyListeners();
  }

  void toggleToolFavoriteByTitle(String title) {
    if (!_favoriteToolKeys.add(title)) {
      _favoriteToolKeys.remove(title);
    }
    _persist();
    notifyListeners();
  }

  Future<void> addDraft({
    required String subject,
    required String recipient,
    required String preview,
    bool favorite = false,
  }) async {
    final draft = DraftModel(
      subject: subject.trim().isEmpty ? 'Untitled Draft' : subject.trim(),
      recipient: recipient.trim().isEmpty ? 'Recipient' : recipient.trim(),
      preview: preview.trim().isEmpty ? 'Generated draft preview' : preview.trim(),
      timeAgo: 'just now',
      isFavorite: favorite,
    );
    _recentDrafts.insert(0, draft);
    if (favorite) {
      _favoriteDraftKeys.add(_draftKey(draft));
    }
    await _persist();
    notifyListeners();
  }

  Future<void> replaceDraft(DraftModel oldDraft, DraftModel newDraft) async {
    final index = _recentDrafts.indexWhere((draft) => _draftKey(draft) == _draftKey(oldDraft));
    if (index == -1) {
      await addDraft(
        subject: newDraft.subject,
        recipient: newDraft.recipient,
        preview: newDraft.preview,
        favorite: newDraft.isFavorite,
      );
      return;
    }

    _recentDrafts[index] = newDraft;
    if (newDraft.isFavorite) {
      _favoriteDraftKeys.add(_draftKey(newDraft));
    } else {
      _favoriteDraftKeys.remove(_draftKey(newDraft));
    }
    await _persist();
    notifyListeners();
  }

  Future<void> deleteDraft(DraftModel draft) async {
    _recentDrafts.removeWhere((item) => _draftKey(item) == _draftKey(draft));
    _favoriteDraftKeys.remove(_draftKey(draft));
    await _persist();
    notifyListeners();
  }

  Future<void> addHistoryMessage({
    required String sender,
    required String channel,
    required String subject,
    required String preview,
    required String time,
    bool pinned = false,
  }) async {
    _historyMessages.insert(
      0,
      MessageModel(
        sender: sender,
        channel: channel,
        subject: subject,
        preview: preview,
        time: time,
        isPinned: pinned,
      ),
    );
    await _persist();
    notifyListeners();
  }

  Future<void> deleteHistoryMessage(MessageModel message) async {
    _historyMessages.removeWhere((item) =>
        item.sender == message.sender &&
        item.channel == message.channel &&
        item.subject == message.subject &&
        item.preview == message.preview);
    await _persist();
    notifyListeners();
  }

  String _draftToJson(DraftModel draft) => jsonEncode({
        'subject': draft.subject,
        'recipient': draft.recipient,
        'preview': draft.preview,
        'timeAgo': draft.timeAgo,
        'isFavorite': draft.isFavorite,
      });

  DraftModel _draftFromJson(String json) {
    final map = jsonDecode(json) as Map<String, dynamic>;
    return DraftModel(
      subject: map['subject'] as String? ?? 'Untitled Draft',
      recipient: map['recipient'] as String? ?? 'Recipient',
      preview: map['preview'] as String? ?? 'Generated draft preview',
      timeAgo: map['timeAgo'] as String? ?? 'just now',
      isFavorite: map['isFavorite'] as bool? ?? false,
    );
  }

  String _messageToJson(MessageModel message) => jsonEncode({
        'sender': message.sender,
        'channel': message.channel,
        'subject': message.subject,
        'preview': message.preview,
        'time': message.time,
        'isPinned': message.isPinned,
      });

  MessageModel _messageFromJson(String json) {
    final map = jsonDecode(json) as Map<String, dynamic>;
    return MessageModel(
      sender: map['sender'] as String? ?? 'Unknown',
      channel: map['channel'] as String? ?? 'Email',
      subject: map['subject'] as String? ?? 'Untitled',
      preview: map['preview'] as String? ?? '',
      time: map['time'] as String? ?? 'Just now',
      isPinned: map['isPinned'] as bool? ?? false,
    );
  }
}
