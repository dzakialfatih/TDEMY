import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class CourseManagementScreen extends StatelessWidget {
  const CourseManagementScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.bgPage,
    appBar: AppBar(title: const Text('Course Management')),
    body: const Center(child: Text('Course Management')),
  );
}
