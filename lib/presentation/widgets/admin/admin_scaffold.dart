import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../providers/auth_provider.dart';

class AdminScaffold extends StatelessWidget {
  final String screenTitle;
  final Widget child;

  const AdminScaffold({
    Key? key,
    required this.screenTitle,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(screenTitle),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          Consumer<AuthProvider>(
            builder: (context, auth, _) => Padding(
              padding: const EdgeInsets.all(AppDimens.paddingM),
              child: CircleAvatar(
                radius: 16,
                backgroundColor: AppColors.primary,
                child: Text(
                  auth.user?.initials ?? '?',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: AppDimens.paddingM),
        ],
      ),
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppDimens.paddingL),
                child: Row(
                  children: [
                    const Icon(Icons.shield_outlined, color: AppColors.primary, size: 32),
                    const SizedBox(width: AppDimens.paddingM),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('TDEMY', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        Text(
                          'ADMIN PANEL',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Divider(),
              _DrawerItem(
                icon: Icons.dashboard_outlined,
                label: 'Admin Dashboard',
                route: '/admin',
              ),
              _DrawerItem(
                icon: Icons.people_outline,
                label: 'User Management',
                route: '/admin/users',
              ),
              _DrawerItem(
                icon: Icons.menu_book_outlined,
                label: 'Course Management',
                route: '/admin/courses',
              ),
              _DrawerItem(
                icon: Icons.add_circle_outline,
                label: 'Create Course',
                route: '/admin/courses/create',
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.all(AppDimens.paddingL),
                child: Text(
                  'V1.0.0 MVP',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textMuted,
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: child,
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String route;

  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    final currentPath = GoRouterState.of(context).uri.path;
    final isActive = currentPath == route;

    return ListTile(
      leading: Icon(icon, color: isActive ? AppColors.primary : AppColors.primaryDark),
      title: Text(
        label,
        style: TextStyle(
          color: isActive ? AppColors.primary : AppColors.primaryDark,
        ),
      ),
      tileColor: isActive ? AppColors.primaryLight : null,
      onTap: () {
        Scaffold.of(context).closeDrawer();
        context.go(route);
      },
    );
  }
}
