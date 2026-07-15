import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'package:own_f_ai_email_writer/app.dart';
import 'package:own_f_ai_email_writer/data/repositories/app_repository.dart';
import 'package:own_f_ai_email_writer/viewmodels/app_shell_viewmodel.dart';
import 'package:own_f_ai_email_writer/viewmodels/theme_viewmodel.dart';

void main() {
  testWidgets('app boots with dashboard shell', (WidgetTester tester) async {
    final repository = AppRepository();
    final themeViewModel = ThemeViewModel(repository);
    final shellViewModel = AppShellViewModel();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<AppRepository>.value(value: repository),
          ChangeNotifierProvider<ThemeViewModel>.value(value: themeViewModel),
          ChangeNotifierProvider<AppShellViewModel>.value(value: shellViewModel),
        ],
        child: ResponsiveSizer(
          builder: (context, orientation, screenType) {
            return const App();
          },
        ),
      ),
    );

    await tester.pump();

    expect(find.text('AI Email Writer'), findsOneWidget);
  });
}
