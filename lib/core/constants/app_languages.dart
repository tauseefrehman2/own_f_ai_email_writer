class AppLanguageOption {
  const AppLanguageOption({
    required this.language,
    required this.country,
    required this.countryCode,
    required this.nativeName,
  });

  final String language;
  final String country;
  final String countryCode;
  final String nativeName;

  String get flag => countryCode.toFlagEmoji();
  String get displayName => '$language ($country)';
  String get searchIndex => '$language $country $nativeName';
}

extension CountryCodeFlagExtension on String {
  String toFlagEmoji() {
    final code = trim().toUpperCase();
    if (code.length != 2) return '🌐';
    final first = code.codeUnitAt(0) + 0x1F1A5;
    final second = code.codeUnitAt(1) + 0x1F1A5;
    return String.fromCharCodes([first, second]);
  }
}

class AppLanguageOptions {
  static const List<AppLanguageOption> all = [
    AppLanguageOption(language: 'English', country: 'United States', countryCode: 'US', nativeName: 'English'),
    AppLanguageOption(language: 'Urdu', country: 'Pakistan', countryCode: 'PK', nativeName: 'اردو'),
    AppLanguageOption(language: 'Arabic', country: 'Saudi Arabia', countryCode: 'SA', nativeName: 'العربية'),
    AppLanguageOption(language: 'Hindi', country: 'India', countryCode: 'IN', nativeName: 'हिन्दी'),
    AppLanguageOption(language: 'Spanish', country: 'Spain', countryCode: 'ES', nativeName: 'Español'),
    AppLanguageOption(language: 'French', country: 'France', countryCode: 'FR', nativeName: 'Français'),
    AppLanguageOption(language: 'German', country: 'Germany', countryCode: 'DE', nativeName: 'Deutsch'),
    AppLanguageOption(language: 'Italian', country: 'Italy', countryCode: 'IT', nativeName: 'Italiano'),
    AppLanguageOption(language: 'Portuguese', country: 'Brazil', countryCode: 'BR', nativeName: 'Português'),
    AppLanguageOption(language: 'Turkish', country: 'Turkey', countryCode: 'TR', nativeName: 'Türkçe'),
    AppLanguageOption(language: 'Russian', country: 'Russia', countryCode: 'RU', nativeName: 'Русский'),
    AppLanguageOption(language: 'Chinese', country: 'China', countryCode: 'CN', nativeName: '中文'),
    AppLanguageOption(language: 'Japanese', country: 'Japan', countryCode: 'JP', nativeName: '日本語'),
    AppLanguageOption(language: 'Korean', country: 'South Korea', countryCode: 'KR', nativeName: '한국어'),
    AppLanguageOption(language: 'Persian', country: 'Iran', countryCode: 'IR', nativeName: 'فارسی'),
    AppLanguageOption(language: 'Bengali', country: 'Bangladesh', countryCode: 'BD', nativeName: 'বাংলা'),
    AppLanguageOption(language: 'Malay', country: 'Malaysia', countryCode: 'MY', nativeName: 'Bahasa Melayu'),
    AppLanguageOption(language: 'Indonesian', country: 'Indonesia', countryCode: 'ID', nativeName: 'Bahasa Indonesia'),
    AppLanguageOption(language: 'Thai', country: 'Thailand', countryCode: 'TH', nativeName: 'ไทย'),
    AppLanguageOption(language: 'Vietnamese', country: 'Vietnam', countryCode: 'VN', nativeName: 'Tiếng Việt'),
    AppLanguageOption(language: 'Dutch', country: 'Netherlands', countryCode: 'NL', nativeName: 'Nederlands'),
    AppLanguageOption(language: 'Polish', country: 'Poland', countryCode: 'PL', nativeName: 'Polski'),
    AppLanguageOption(language: 'Swedish', country: 'Sweden', countryCode: 'SE', nativeName: 'Svenska'),
    AppLanguageOption(language: 'Norwegian', country: 'Norway', countryCode: 'NO', nativeName: 'Norsk'),
    AppLanguageOption(language: 'Danish', country: 'Denmark', countryCode: 'DK', nativeName: 'Dansk'),
    AppLanguageOption(language: 'Finnish', country: 'Finland', countryCode: 'FI', nativeName: 'Suomi'),
    AppLanguageOption(language: 'Greek', country: 'Greece', countryCode: 'GR', nativeName: 'Ελληνικά'),
    AppLanguageOption(language: 'Czech', country: 'Czech Republic', countryCode: 'CZ', nativeName: 'Čeština'),
    AppLanguageOption(language: 'Romanian', country: 'Romania', countryCode: 'RO', nativeName: 'Română'),
    AppLanguageOption(language: 'Hungarian', country: 'Hungary', countryCode: 'HU', nativeName: 'Magyar'),
    AppLanguageOption(language: 'Ukrainian', country: 'Ukraine', countryCode: 'UA', nativeName: 'Українська'),
    AppLanguageOption(language: 'Hebrew', country: 'Israel', countryCode: 'IL', nativeName: 'עברית'),
    AppLanguageOption(language: 'Swahili', country: 'Kenya', countryCode: 'KE', nativeName: 'Kiswahili'),
    AppLanguageOption(language: 'Filipino', country: 'Philippines', countryCode: 'PH', nativeName: 'Filipino'),
  ];

  static List<String> get shortNames => all.map((option) => option.language).toList(growable: false);

  static AppLanguageOption byLanguage(String language) {
    return all.firstWhere(
      (option) => option.language.toLowerCase() == language.toLowerCase(),
      orElse: () => all.first,
    );
  }
}
