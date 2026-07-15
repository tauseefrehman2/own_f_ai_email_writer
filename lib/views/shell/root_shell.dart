import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';
import '../../core/extensions/context_extensions.dart';
import '../../data/repositories/app_repository.dart';
import '../../models/app_nav_item.dart';
import '../../viewmodels/app_shell_viewmodel.dart';
import '../../widgets/app_widgets.dart';
import '../screens/ai_tools_page.dart';
import '../screens/history_page.dart';
import '../screens/home_page.dart';
import '../screens/settings_page.dart';

class RootShell extends StatelessWidget {
  const RootShell({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = context.read<AppRepository>();

    final pages = <Widget>[
      const HomePageContent(),
      const AIToolsPage(),
      const HistoryPageContent(),
      const SettingsPageContent(),
    ];

    return Scaffold(
      body: Consumer<AppShellViewModel>(
        builder: (context, shellViewModel, _) {
          return IndexedStack(
            index: shellViewModel.currentIndex,
            children: pages,
          );
        },
      ),
      bottomNavigationBar: Consumer<AppShellViewModel>(
        builder: (context, shellViewModel, _) {
          return _AnimatedBottomNav(
            currentIndex: shellViewModel.currentIndex,
            onTap: shellViewModel.setIndex,
            items: repository.bottomNavItems,
          );
        },
      ),
    );
  }
}

class _AnimatedBottomNav extends StatelessWidget {
  const _AnimatedBottomNav({
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<AppNavItem> items;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Container(
      margin: EdgeInsets.fromLTRB(4.w, 0, 4.w, 2.h),
      padding: EdgeInsets.all(1.2.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark.withOpacity(0.96) : Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
        boxShadow: const [
          BoxShadow(color: Color(0x14000000), blurRadius: 24, offset: Offset(0, 10)),
        ],
      ),
      child: Row(
        children: List.generate(items.length, (index) {
          final item = items[index];
          final selected = index == currentIndex;
          return Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              padding: EdgeInsets.symmetric(vertical: 1.2.h),
              decoration: BoxDecoration(
                color: selected ? AppColors.primary.withOpacity(isDark ? 0.28 : 0.12) : Colors.transparent,
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
              child: InkWell(
                onTap: () => onTap(index),
                borderRadius: BorderRadius.circular(AppRadius.lg),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      item.icon,
                      size: selected ? 19.sp : 18.sp,
                      color: selected ? AppColors.primary : (isDark ? AppColors.mutedDark : AppColors.mutedLight),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.labelSmall?.copyWith(
                        color: selected ? AppColors.primary : (isDark ? AppColors.mutedDark : AppColors.mutedLight),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
