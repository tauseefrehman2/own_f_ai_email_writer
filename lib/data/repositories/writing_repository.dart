import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../models/app_card_models.dart';
import '../../models/app_entity_models.dart';

class WritingRepository extends ChangeNotifier {
  final Set<String> _favoriteTemplateKeys = <String>{
    'Business',
    'Follow-up',
    'Thank You',
    'Cover Letter',
    'Birthday Wishes',
  };

  final Set<String> _favoriteDraftKeys = <String>{
    'Partnership follow-up||Acme Studio',
    'Proposal acceptance||Horizon LLC',
  };

  final Set<String> _favoriteToolKeys = <String>{};

  String _templateKey(TemplateModel model) => model.title;
  String _draftKey(DraftModel model) => '${model.subject}||${model.recipient}';
  String _toolKey(TemplateModel model) => model.title;

  List<ActionCardModel> get homeActions => const [
        ActionCardModel(
          title: 'Create Email',
          subtitle: 'Compose polished emails quickly',
          icon: Icons.edit_note_rounded,
          route: AppRoutes.emailGenerator,
          gradientStart: AppColors.primary,
          gradientEnd: AppColors.accent,
        ),
        ActionCardModel(
          title: 'Reply Email',
          subtitle: 'Craft replies with the right tone',
          icon: Icons.reply_rounded,
          route: AppRoutes.replyEmail,
          gradientStart: Color(0xFF198D61),
          gradientEnd: Color(0xFF77D9A8),
        ),
        ActionCardModel(
          title: 'Templates',
          subtitle: 'Browse ready-to-use formats',
          icon: Icons.layers_rounded,
          route: AppRoutes.emailTemplates,
          gradientStart: Color(0xFF0F8D64),
          gradientEnd: Color(0xFF30C67C),
        ),
        ActionCardModel(
          title: 'AI Tools',
          subtitle: 'Open writing utilities',
          icon: Icons.auto_fix_high_rounded,
          route: AppRoutes.aiTools,
          gradientStart: Color(0xFF16784D),
          gradientEnd: Color(0xFF42DB8D),
        ),
        ActionCardModel(
          title: 'History',
          subtitle: 'Review saved drafts',
          icon: Icons.restore_rounded,
          route: AppRoutes.history,
          gradientStart: Color(0xFF1D6A48),
          gradientEnd: Color(0xFF94E8B9),
        ),
        ActionCardModel(
          title: 'Workspace',
          subtitle: 'Jump into client work',
          icon: Icons.dashboard_customize_rounded,
          route: AppRoutes.workspace,
          gradientStart: Color(0xFF245B43),
          gradientEnd: Color(0xFF4CCB8A),
        ),
      ];

  List<DraftModel> get recentDrafts => const [
        DraftModel(
          subject: 'Partnership follow-up',
          recipient: 'Acme Studio',
          preview: 'Thanks for the quick call earlier. I wanted to recap our next steps and the timeline we discussed...',
          timeAgo: '12 min ago',
          isFavorite: true,
        ),
        DraftModel(
          subject: 'Cold outreach for design audit',
          recipient: 'Marketing Lead',
          preview: 'I reviewed your landing page and noticed a few opportunities to improve conversion and clarity...',
          timeAgo: '1 hr ago',
          isFavorite: false,
        ),
        DraftModel(
          subject: 'Proposal acceptance',
          recipient: 'Horizon LLC',
          preview: 'I\'m excited to confirm we can start on Monday. Attached is the final scope and milestone timeline...',
          timeAgo: '3 hrs ago',
          isFavorite: true,
        ),
      ];

  List<TemplateModel> get templates => const [
        TemplateModel(title: 'Business', category: 'Business', description: 'Formal business updates, proposals, and follow-ups.', icon: Icons.business_center_rounded, isFavorite: true),
        TemplateModel(title: 'Job Application', category: 'Career', description: 'Applications, cover notes, and interview follow-ups.', icon: Icons.badge_rounded, isFavorite: false),
        TemplateModel(title: 'Cover Letter', category: 'Career', description: 'Role-specific letters with a strong opening.', icon: Icons.description_rounded, isFavorite: true),
        TemplateModel(title: 'Cold Email', category: 'Marketing', description: 'High-converting outreach for prospects and leads.', icon: Icons.campaign_rounded, isFavorite: false),
        TemplateModel(title: 'Follow-up', category: 'Business', description: 'Polite reminders after meetings or proposals.', icon: Icons.alarm_on_rounded, isFavorite: true),
        TemplateModel(title: 'Thank You', category: 'Personal', description: 'Appreciation messages for meetings and gifts.', icon: Icons.volunteer_activism_rounded, isFavorite: true),
        TemplateModel(title: 'Apology', category: 'Personal', description: 'Sincere and balanced apology drafts.', icon: Icons.sentiment_satisfied_rounded, isFavorite: false),
        TemplateModel(title: 'Meeting Request', category: 'Business', description: 'Invite prospects and colleagues to connect.', icon: Icons.event_available_rounded, isFavorite: false),
        TemplateModel(title: 'Holiday Greetings', category: 'Seasonal', description: 'Professional seasonal greeting messages.', icon: Icons.verified_rounded, isFavorite: false),
        TemplateModel(title: 'Birthday Wishes', category: 'Personal', description: 'Friendly and thoughtful birthday messages.', icon: Icons.cake_rounded, isFavorite: true),
        TemplateModel(title: 'Family Invitation', category: 'Personal', description: 'Warm invitation text for family events.', icon: Icons.family_restroom_rounded, isFavorite: false),
      ];

  List<TemplateModel> get aiTools => const [
        TemplateModel(title: 'Create Cold Email', category: 'Sales', description: 'Build a polished outreach email from scratch.', icon: Icons.local_fire_department_rounded, isFavorite: false),
        TemplateModel(title: 'Grammar Fix', category: 'Editing', description: 'Polish grammar, clarity, and structure.', icon: Icons.spellcheck_rounded, isFavorite: false),
        TemplateModel(title: 'Rewrite', category: 'Editing', description: 'Retain meaning while improving flow.', icon: Icons.edit_rounded, isFavorite: false),
        TemplateModel(title: 'Improve Writing', category: 'Editing', description: 'Enhance style, tone, and confidence.', icon: Icons.auto_awesome_mosaic_rounded, isFavorite: false),
        TemplateModel(title: 'Subject Generator', category: 'Inbox', description: 'Generate high-CTR subject lines.', icon: Icons.subject_rounded, isFavorite: false),
        TemplateModel(title: 'Summarize', category: 'Productivity', description: 'Condense long content into clear highlights.', icon: Icons.summarize_rounded, isFavorite: false),
        TemplateModel(title: 'Translate', category: 'Language', description: 'Translate while preserving tone and intent.', icon: Icons.translate_rounded, isFavorite: false),
        TemplateModel(title: 'Questions Generator', category: 'Research', description: 'Create follow-up questions and prompts.', icon: Icons.question_answer_rounded, isFavorite: false),
        TemplateModel(title: 'Expand', category: 'Editing', description: 'Add detail without losing clarity.', icon: Icons.open_in_full_rounded, isFavorite: false),
        TemplateModel(title: 'Shorten', category: 'Editing', description: 'Trim long text to the essentials.', icon: Icons.minimize_rounded, isFavorite: false),
      ];

  List<PromptModel> get recentPrompts => const [
        PromptModel(title: 'Friendly tone', prompt: 'Write a concise and warm reply that confirms the timeline and next steps.'),
        PromptModel(title: 'Urgent follow-up', prompt: 'Create a respectful follow-up asking for an update without sounding pushy.'),
        PromptModel(title: 'Sales outreach', prompt: 'Draft an email that highlights value, keeps it short, and ends with a clear CTA.'),
      ];

  List<MessageModel> get historyMessages => const [
        MessageModel(
          sender: 'Horizon LLC',
          channel: 'Email',
          subject: 'Project kickoff alignment',
          preview: 'I have attached the kickoff agenda and would love your final input before the meeting...',
          time: 'Today, 9:40 AM',
          isPinned: true,
        ),
        MessageModel(
          sender: 'Sarah Khan',
          channel: 'WhatsApp',
          subject: 'Quick update',
          preview: 'Just checking whether you had a chance to review the revised scope document.',
          time: 'Yesterday',
          isPinned: false,
        ),
        MessageModel(
          sender: 'Apex Solutions',
          channel: 'LinkedIn',
          subject: 'Intro message',
          preview: 'Would you be open to a short call next week to explore a collaboration?',
          time: '2 days ago',
          isPinned: true,
        ),
      ];

  bool isDraftFavorite(DraftModel model) => _favoriteDraftKeys.contains(_draftKey(model));

  void toggleDraftFavorite(DraftModel model) {
    final key = _draftKey(model);
    if (!_favoriteDraftKeys.add(key)) {
      _favoriteDraftKeys.remove(key);
    }
    notifyListeners();
  }

  List<TemplateModel> get favoriteTemplates => templates.where(isTemplateFavorite).toList(growable: false);

  bool isTemplateFavorite(TemplateModel model) => _favoriteTemplateKeys.contains(_templateKey(model));

  void toggleTemplateFavorite(TemplateModel model) {
    final key = _templateKey(model);
    if (!_favoriteTemplateKeys.add(key)) {
      _favoriteTemplateKeys.remove(key);
    }
    notifyListeners();
  }

  bool isToolFavorite(TemplateModel model) => _favoriteToolKeys.contains(_toolKey(model));

  bool isToolFavoriteByTitle(String title) => _favoriteToolKeys.contains(title);

  void toggleToolFavorite(TemplateModel model) {
    final key = _toolKey(model);
    if (!_favoriteToolKeys.add(key)) {
      _favoriteToolKeys.remove(key);
    }
    notifyListeners();
  }

  void toggleToolFavoriteByTitle(String title) {
    if (!_favoriteToolKeys.add(title)) {
      _favoriteToolKeys.remove(title);
    }
    notifyListeners();
  }
}
