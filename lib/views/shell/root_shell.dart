import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_shadows.dart';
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
    final navBackground = isDark ? AppColors.cardDark.withValues(alpha: 0.82) : AppColors.white.withValues(alpha: 0.88);
    final borderColor = isDark ? AppColors.white.withValues(alpha: 0.07) : AppColors.white.withValues(alpha: 0.72);

    return SafeArea(
      minimum: EdgeInsets.fromLTRB(5.w, 0.6.h, 5.w, 2.2.h),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(3.6.h),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            margin: EdgeInsets.zero,
            padding: EdgeInsets.symmetric(horizontal: 2.2.w, vertical: 1.1.h),
            decoration: BoxDecoration(
              color: navBackground,
              borderRadius: BorderRadius.circular(3.6.h),
              border: Border.all(color: borderColor),
              boxShadow: AppShadows.floating(isDark: isDark),
            ),
            child: Row(
              children: List.generate(items.length, (index) {
                final item = items[index];
                final selected = index == currentIndex;
                final iconColor = selected ? AppColors.forestGreen : const Color(0xFF999999);
                final labelColor = selected ? AppColors.forestGreen : const Color(0xFF999999);

                return Expanded(
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => onTap(index),
                      borderRadius: BorderRadius.circular(AppRadius.xl),
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 0.55.h, horizontal: 0.5.w),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              curve: Curves.easeOutCubic,
                              padding: EdgeInsets.all(selected ? 1.25.h : 1.05.h),
                              decoration: BoxDecoration(
                                color: selected
                                    ? AppColors.forestGreen.withValues(alpha: isDark ? 0.16 : 0.10)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(AppRadius.pill),
                                border: selected
                                    ? Border.all(
                                        color: AppColors.forestGreen.withValues(alpha: isDark ? 0.22 : 0.10),
                                      )
                                    : null,
                              ),
                              child: Icon(
                                item.icon,
                                size: 18.sp,
                                color: iconColor,
                              ),
                            ),
                            SizedBox(height: 0.45.h),
                            Text(
                              item.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.labelSmall?.copyWith(
                                color: labelColor,
                                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 0.55.h),
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              curve: Curves.easeOutCubic,
                              height: 0.45.h,
                              width: selected ? 6.5.w : 0,
                              decoration: BoxDecoration(
                                color: AppColors.forestGreen,
                                borderRadius: BorderRadius.circular(AppRadius.pill),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
