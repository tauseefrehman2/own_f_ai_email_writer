import 'package:flutter/material.dart';

import '../../core/routes/app_routes.dart';
import '../../models/app_nav_item.dart';

class AppNavigationRepository {
  List<AppNavItem> get bottomNavItems => const [
        AppNavItem(label: 'Home', icon: Icons.home_rounded, route: AppRoutes.home),
        AppNavItem(label: 'Tools', icon: Icons.auto_fix_high_rounded, route: AppRoutes.aiTools),
        AppNavItem(label: 'History', icon: Icons.history_rounded, route: AppRoutes.history),
        AppNavItem(label: 'Favorite', icon: Icons.favorite_rounded, route: AppRoutes.home),
        AppNavItem(label: 'Template', icon: Icons.grid_view_rounded, route: AppRoutes.emailTemplates),
      ];
}
