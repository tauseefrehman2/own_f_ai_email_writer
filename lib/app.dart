import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'viewmodels/theme_viewmodel.dart';
import 'views/shell/root_shell.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeViewModel>(
      builder: (context, themeViewModel, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'AI Email Writer',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeViewModel.themeMode,
          onGenerateRoute: AppRoutes.onGenerateRoute,
          initialRoute: AppRoutes.root,
          builder: (context, child) => child ?? const RootShell(),
        );
      },
    );
  }
}
