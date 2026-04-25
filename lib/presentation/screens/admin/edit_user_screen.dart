import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class EditUserScreen extends StatelessWidget {
  final int userId;

  const EditUserScreen({Key? key, required this.userId}) : super(key: key);

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.bgPage,
    appBar: AppBar(title: const Text('Edit User')),
    body: Center(child: Text('Edit User $userId')),
  );
}
