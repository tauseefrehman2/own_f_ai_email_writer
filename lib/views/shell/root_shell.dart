import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_shadows.dart';
import '../../core/routes/app_routes.dart';
import '../../core/extensions/context_extensions.dart';
import '../../data/repositories/app_repository.dart';
import '../../models/app_nav_item.dart';
import '../../viewmodels/app_shell_viewmodel.dart';
import '../../widgets/app_widgets.dart';
import '../screens/ai_tools_page.dart';
import '../screens/email_templates_page.dart';
import '../screens/favorites_page.dart';
import '../screens/history_page.dart';
import '../screens/home_page.dart';

class RootShell extends StatelessWidget {
  const RootShell({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = context.read<AppRepository>();

    final pages = <Widget>[
      const HomePageContent(),
      const AIToolsPage(),
      const HistoryPageContent(),
      const FavoritesPageContent(),
      const EmailTemplatesPage(),
    ];

    return Scaffold(
      extendBody: true,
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
    final navBackground = isDark
        ? AppColors.cardDark.withValues(alpha: 0.95)
        : AppColors.white.withValues(alpha: 0.97);

    return SafeArea(
      minimum: EdgeInsets.fromLTRB(5.w, 0, 5.w, 2.4.h),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 1.6.w, vertical: 0.55.h),
        decoration: BoxDecoration(
          color: navBackground,
          borderRadius: BorderRadius.circular(3.h),
          border: Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.06)
                : Colors.black.withValues(alpha: 0.07),
            width: 0.6,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.07),
              blurRadius: 18,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: List.generate(items.length, (index) {
            final item = items[index];
            final selected = index == currentIndex;

            final activeIconColor = AppColors.forestGreen;
            final inactiveIconColor = isDark
                ? const Color(0xFF606060)
                : const Color(0xFFAAAAAA);

            final activeLabelColor = AppColors.forestGreen;
            final inactiveLabelColor = isDark
                ? const Color(0xFF606060)
                : const Color(0xFFAAAAAA);

            final activePillColor = isDark
                ? AppColors.forestGreen.withValues(alpha: 0.08)
                : AppColors.forestGreen.withValues(alpha: 0.06);

            return Expanded(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => onTap(index),
                  borderRadius: BorderRadius.circular(AppRadius.xl),
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOutCubic,
                    margin: EdgeInsets.symmetric(horizontal: 0.8.w),
                    padding: EdgeInsets.symmetric(
                        vertical: 0.6.h, horizontal: 0.8.w),
                    decoration: BoxDecoration(
                      color: selected ? activePillColor : Colors.transparent,
                      borderRadius: BorderRadius.circular(AppRadius.xl),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedScale(
                          duration: const Duration(milliseconds: 180),
                          scale: selected ? 1.06 : 1.0,
                          child: Icon(
                            item.icon,
                            size: 19.sp,
                            color: selected
                                ? activeIconColor
                                : inactiveIconColor,
                          ),
                        ),
                        SizedBox(height: 0.35.h),
                        Text(
                          item.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.labelSmall?.copyWith(
                            color: selected
                                ? activeLabelColor
                                : inactiveLabelColor,
                            fontWeight: selected
                                ? FontWeight.w600
                                : FontWeight.w400,
                            fontSize: 12.sp,
                            letterSpacing: 0.1,
                          ),
                        ),
                        SizedBox(height: 0.3.h),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeOutCubic,
                          height: 3.5,
                          width: 3.5,
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.forestGreen
                                : Colors.transparent,
                            shape: BoxShape.circle,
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
    );
  }
}

