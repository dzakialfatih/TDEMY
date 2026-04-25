import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.bgPage,
    appBar: AppBar(title: const Text('Admin Dashboard')),
    body: const Center(child: Text('Admin Dashboard')),
    drawer: Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(child: Text('TDEMY Admin')),
          ListTile(title: const Text('Dashboard'), onTap: () {}),
          ListTile(title: const Text('Users'), onTap: () {}),
          ListTile(title: const Text('Courses'), onTap: () {}),
        ],
      ),
    ),
  );
}
