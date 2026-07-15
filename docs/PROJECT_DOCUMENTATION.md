# AI Email Writer App Documentation

## 1. Project Overview

This repository contains a production-oriented Flutter frontend for an AI Email Writer and productivity workspace app.

The app is frontend only. It does not include:

- Backend APIs
- Firebase
- AI model integration
- Authentication
- Cloud sync

The UI is already wired with Provider, dummy repositories, route management, reusable widgets, theme persistence, and screen-specific ViewModels so that backend integration can be added later without changing the UI architecture.

## 2. Product Vision

The app is designed to feel like a premium productivity tool in the same visual family as:

- ChatGPT
- Notion
- Linear
- Gmail
- Google Workspace

The experience focuses on:

- Fast email creation
- Reply drafting
- Template reuse
- Writing utilities
- History and saved content
- Workspace and freelancer tracking
- Smart message generation
- Message analysis surfaces

## 3. Design Language

The app follows a modern premium green theme with soft surfaces and rounded geometry.

### Visual Direction

- Material 3
- Light and dark themes
- Green primary palette
- Clean whitespace
- Premium spacing rhythm
- Rounded cards and controls
- Soft shadows
- Gentle glass-like cards where suitable
- Minimal but expressive UI

### Color Palette

Centralized in `lib/core/constants/app_colors.dart`.

- Primary: `#1B8F5A`
- Dark Primary: `#136F46`
- Light Green: `#DDF8EA`
- Accent: `#30C67C`
- Background Light: `#F7FAF8`
- Background Dark: `#0F1712`
- Card Light: `#FFFFFF`
- Card Dark: `#1B241F`
- Text Light: `#1E2B22`
- Text Dark: `#FFFFFF`
- Success: `#23C16B`
- Warning: `#F4B740`
- Error: `#E54D42`

### Typography

Typography is centralized in `lib/core/theme/app_text_styles.dart`.

- Font family: `Plus Jakarta Sans`
- Global type styles via `google_fonts`
- Responsive sizing through theme text styles
- All text styles are color-aware for dark mode readability

### Layout Rules

- 8pt spacing rhythm
- Rounded corners in the `18-24` range
- Compact but premium cards
- Responsive sizing through `responsive_sizer`
- No direct `MediaQuery` sizing in UI code

## 4. Architecture

The app uses a clean MVVM-style architecture with Provider.

### Layer Responsibilities

- `models/` contains immutable data objects
- `viewmodels/` contains screen state and UI actions
- `views/` contains screen widgets
- `widgets/` contains reusable UI primitives
- `data/repositories/` contains dummy data and shared app state
- `core/` contains design system tokens, routing, utilities, and helpers

### Current Repository Split

- `AppRepository` acts as a facade/composition root
- `WritingRepository` holds email, template, history, and favorite state
- `WorkspaceRepository` holds clients, projects, payments, meetings, tasks, and important dates
- `AppNavigationRepository` holds bottom navigation config

This split keeps the architecture easier to extend and later replace with API-backed repositories.

## 5. State Management

Provider is used across the app.

### Rules Followed

- No `setState()` for business logic
- State lives in ViewModels or repositories
- UI reads state through `Consumer` or `context.watch`
- Controllers are used where text input is needed
- Favorite state and theme state are centrally managed

### Main State Holders

- `ThemeViewModel`
- `AppShellViewModel`
- `HomeViewModel`
- `TemplatesViewModel`
- `WorkspaceViewModel`
- `HistoryViewModel`
- `SettingsViewModel`
- `EmailGeneratorViewModel`
- `ReplyEmailViewModel`
- `EmailCustomizationViewModel`
- `EmailTemplatesViewModel`
- `AIToolsViewModel`
- `EmailHistoryViewModel`
- `SmartEmailAnalyzerViewModel`
- `FreelancerWorkspaceViewModel`
- `ClientProfileViewModel`
- `ProjectDetailsViewModel`
- `AICommunicationGeneratorViewModel`
- `MessageHistoryViewModel`
- `SmartDashboardViewModel`
- `FollowUpSystemViewModel`
- `LoveMessageGeneratorViewModel`
- `ValentineGeneratorViewModel`
- `GreetingGeneratorViewModel`
- `StylishMessageViewModel`
- `MessageGeneratorsViewModel`
- `SavedImportantDatesViewModel`
- `ThankYouMessageViewModel`
- `OtherMessageGeneratorsViewModel`
- `MeetingRequestViewModel`
- `ImportantDatesViewModel`
- `TaskManagerViewModel`
- `GeneratorToolDetailViewModel`

## 6. Navigation

Navigation uses named routes via `lib/core/routes/app_routes.dart`.

### Bottom Navigation Tabs

The bottom navigation contains exactly four tabs:

- Home
- Tools
- History
- Settings

### Route Design

- Root shell route: `/`
- Feature routes for every generator, workspace surface, and utility page
- Screen wrapper files in `lib/views/screens/` export the actual feature widgets for cleaner imports

## 7. Responsive Design

Responsive behavior is powered by `responsive_sizer`.

Allowed units used in the app:

- `.w`
- `.h`
- `.sp`
- `.dp`

The layout is designed to handle:

- Small Android phones
- Large phones
- Tablets
- Landscape mode

## 8. Shared UI Helpers

### App UI Actions

`lib/core/helpers/app_ui_actions.dart` provides:

- Copy to clipboard
- Share fallback via clipboard
- Snackbar feedback

### Context Extensions

`lib/core/extensions/context_extensions.dart` provides:

- `isDarkMode`
- `colors`
- `textTheme`

### Formatters

`lib/core/utils/formatters.dart` contains formatting helpers used by the UI.

## 9. Reusable Widgets

Reusable UI is centralized in `lib/widgets/app_widgets.dart` and exported via thin wrapper files.

### Main Shared Components

- `AppPageScaffold`
- `AppSearchBar`
- `AppPrimaryButton`
- `AppOutlinedButton`
- `AppGlassCard`
- `AppStatCard`
- `AppActionCard`
- `AppSectionHeader`
- `AppSectionGrid`
- `AppChip`
- `AppCustomizationChips`
- `AppBadge`
- `AppTag`
- `AppSlidableCard`
- `AppConfirmationDialog`
- `AppLoadingState`
- `AppErrorState`
- `AppEmptyState`
- `AppFavoriteIconButton`

### Thin Export Files

- `lib/widgets/app_buttons.dart`
- `lib/widgets/app_cards.dart`
- `lib/widgets/app_dialogs.dart`
- `lib/widgets/app_inputs.dart`
- `lib/widgets/app_lists.dart`
- `lib/widgets/app_navigation.dart`
- `lib/widgets/app_page_scaffold.dart`
- `lib/widgets/app_sections.dart`
- `lib/widgets/app_states.dart`

## 10. Data and Models

### Data Repositories

- `lib/data/repositories/app_repository.dart`
- `lib/data/repositories/app_navigation_repository.dart`
- `lib/data/repositories/writing_repository.dart`
- `lib/data/repositories/workspace_repository.dart`

### Model Types

Located in `lib/models/`.

- `AppNavItem`
- `ActionCardModel`
- `StatCardModel`
- `SectionHeaderModel`
- `PromptModel`
- `TimelineEntryModel`
- `TemplateModel`
- `DraftModel`
- `ClientModel`
- `ProjectModel`
- `MessageModel`
- `TaskModel`
- `PaymentModel`
- `MeetingModel`
- `ImportantDateModel`

## 11. Feature Inventory

### 11.1 Home

File:

- `lib/views/features/tab_pages.dart`

Contains:

- Search bar
- Quick actions
- Overview stats
- Recent drafts
- Favorite templates
- Recent prompts
- Dark mode toggle

### 11.2 Email Writer

Files:

- `lib/views/features/email_tool_pages.dart`
- `lib/views/screens/email_generator_page.dart`
- `lib/views/screens/reply_email_page.dart`
- `lib/views/screens/email_customization_page.dart`

Contains:

- Email generator
- Reply generator
- Customization controls
- Live preview card
- Copy/share/save/favorite actions

### 11.3 Email Templates

Files:

- `lib/views/features/email_tool_pages.dart`
- `lib/views/screens/email_templates_page.dart`

Contains:

- Category filters
- Search
- Template cards
- Favorite toggle
- Template navigation to generator

### 11.4 AI Writing Tools

Files:

- `lib/views/features/email_tool_pages.dart`
- `lib/views/screens/ai_tools_page.dart`
- `lib/views/screens/generator_tool_detail_page.dart`

Contains:

- Grid of writing tools
- Tool detail page
- Copy/share/favorite actions
- Search over tools

### 11.5 Email History

Files:

- `lib/views/features/email_tool_pages.dart`
- `lib/views/screens/email_history_page.dart`

Contains:

- Saved drafts list
- Favorite state
- Template/history style cards

### 11.6 History

File:

- `lib/views/features/tab_pages.dart`

Contains:

- Search
- Filter chips
- Slidable cards
- Copy/share/edit/delete actions
- Confirmation dialog

### 11.7 Settings

File:

- `lib/views/features/tab_pages.dart`

Contains:

- Theme switcher
- Notification toggle
- Font size control
- Support links
- App data summary

### 11.8 Smart Email Analyzer

File:

- `lib/views/features/workspace_feature_pages.dart`

Contains:

- Summary cards
- Suggested actions
- Contacts
- Tasks
- Calendar
- Deadlines

### 11.9 Freelancer Workspace

Files:

- `lib/views/features/workspace_feature_pages.dart`
- `lib/views/screens/freelancer_workspace_page.dart`

Contains:

- Dashboard stats
- Clients
- Projects
- Messages
- Payments
- Tasks
- Meetings
- Hub cards

### 11.10 Client Profile

Files:

- `lib/views/features/workspace_feature_pages.dart`
- `lib/views/screens/client_profile_page.dart`

Contains:

- Avatar
- Communication history
- Payments
- Tasks

### 11.11 Project Details

Files:

- `lib/views/features/workspace_feature_pages.dart`
- `lib/views/screens/project_details_page.dart`

Contains:

- Status
- Budget
- Remaining
- Progress
- Milestones
- Requirements

### 11.12 AI Communication Generator

Files:

- `lib/views/features/workspace_feature_pages.dart`
- `lib/views/screens/ai_communication_generator_page.dart`

Contains:

- Email
- WhatsApp
- LinkedIn
- Fiverr
- Upwork
- SMS
- Preview
- Copy/share/favorite

### 11.13 Message History

Files:

- `lib/views/features/workspace_feature_pages.dart`
- `lib/views/screens/message_history_page.dart`

Contains:

- Search
- Filter chips
- Pinned state
- Message timeline cards

### 11.14 Smart Dashboard

Files:

- `lib/views/features/workspace_feature_pages.dart`
- `lib/views/screens/smart_dashboard_page.dart`

Contains:

- Statistic cards
- Trend chart UI
- Tasks
- Payments
- Meetings
- Recent clients

### 11.15 Follow-up System

Files:

- `lib/views/features/workspace_feature_pages.dart`
- `lib/views/screens/follow_up_system_page.dart`

Contains:

- Upcoming
- Completed
- Pending
- Reminder cards

### 11.16 Love Message Generator

Files:

- `lib/views/features/workspace_feature_pages.dart`
- `lib/views/screens/love_message_generator_page.dart`

Contains:

- Recipient
- Relationship
- Occasion
- Memory
- Tone
- Length
- Language
- Emoji level
- Preview
- Copy/share/favorite

### 11.17 Valentine Generator

Files:

- `lib/views/features/workspace_feature_pages.dart`
- `lib/views/screens/valentine_generator_page.dart`

Contains:

- Category-based romantic message cards

### 11.18 Greeting Generator

Files:

- `lib/views/features/workspace_feature_pages.dart`
- `lib/views/screens/greeting_generator_page.dart`

Contains:

- Birthday
- Wedding
- Anniversary
- Graduation
- New Job
- Ramadan
- Eid
- Christmas
- New Year
- Mother’s Day
- Father’s Day

### 11.19 Stylish Message

Files:

- `lib/views/features/workspace_feature_pages.dart`
- `lib/views/screens/stylish_message_page.dart`

Contains:

- Unicode style
- Normal style
- Decoration
- Symbols
- Emoji preview

### 11.20 Other Message Generators

Files:

- `lib/views/features/workspace_feature_pages.dart`
- `lib/views/screens/other_message_generators_page.dart`

Contains:

- Friendship
- Motivational
- Sorry
- Proposal
- Pickup
- Funny
- Compliment
- Invitation
- Festival
- Caption
- Status
- Good Morning
- Good Night
- Breakup
- Appreciation

### 11.21 Saved Important Dates

Files:

- `lib/views/features/workspace_feature_pages.dart`
- `lib/views/screens/saved_important_dates_page.dart`

Contains:

- Birthday cards
- Anniversary cards
- Reminder cards
- Calendar-style list items

### 11.22 Additional Utility Screens

- `ThankYouMessagePage`
- `MeetingRequestPage`
- `ImportantDatesPage`
- `TaskManagerPage`

## 12. Current Functional Behaviors

The frontend currently supports:

- Light/dark theme switching
- Persisted theme mode
- Responsive layout behavior
- Search bars on major lists
- Filter chips on templates and history
- Favorite toggles on drafts/templates/tools
- Copy to clipboard actions
- Share fallback to clipboard
- Snackbar feedback
- Clear/regenerate actions
- Confirmation dialog for delete flows
- Slidable action UI for history cards
- Live preview updates for generator inputs

## 13. Design Patterns Used

### Preferred UI Patterns

- Glass cards for surfaces
- Rounded cards and buttons
- Chips for filtering and customization
- Section headers for hierarchy
- Stat cards for dashboard metrics
- Slide actions for list management
- Hero-friendly, simple navigation surfaces

### Typography and Contrast Rules

- All main text styles are defined centrally
- Dark mode uses explicit readable foreground colors
- Inputs, chips, and tags are contrast-aware
- No hardcoded inline `TextStyle` for core design

## 14. Current File Organization Strategy

The project uses:

- Feature files for implementation
- Screen wrapper files for import clarity
- Shared widget files for reuse
- Repository split for easier future API replacement

This makes it easier to locate:

- Screen UI
- Shared widgets
- Dummy data
- Theme tokens
- Route definitions
- ViewModel logic

## 15. Future Integration Notes

When backend work starts, the easiest migration path will be:

1. Replace repository methods with API-backed implementations
2. Keep ViewModels unchanged where possible
3. Preserve route and widget structure
4. Add persistent local storage for favorites/settings/history
5. Introduce auth and sync only after UI behavior is stable

## 16. Notes For Maintainers

- The app is intentionally frontend-first.
- Feature widgets should stay thin and reusable.
- Repository split should be preserved.
- Use `responsive_sizer` for layout sizing.
- Keep Plus Jakarta Sans as the global font.
- Keep the green design system consistent across new screens.

