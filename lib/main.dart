import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'app.dart';
import 'data/repositories/app_repository.dart';
import 'viewmodels/app_shell_viewmodel.dart';
import 'viewmodels/feature_viewmodels.dart';
import 'viewmodels/theme_viewmodel.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final repository = AppRepository();
  await repository.writingRepository.load();
  final themeViewModel = ThemeViewModel(repository);
  final settingsViewModel = SettingsViewModel(themeViewModel);
  await themeViewModel.load();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<AppRepository>.value(value: repository),
        ChangeNotifierProvider<ThemeViewModel>.value(value: themeViewModel),
        ChangeNotifierProvider<SettingsViewModel>.value(value: settingsViewModel),
        ChangeNotifierProvider<AppShellViewModel>(
          create: (_) => AppShellViewModel(),
        ),
      ],
      child: ResponsiveSizer(
        builder: (context, orientation, screenType) {
          return const App();
        },
      ),
    ),
  );
}
