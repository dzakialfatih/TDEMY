import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class CourseDetailScreen extends StatelessWidget {
  final int courseId;

  const CourseDetailScreen({
    Key? key,
    required this.courseId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPage,
      appBar: AppBar(title: const Text('Course Details')),
      body: Center(
        child: Text('Course ID: $courseId'),
      ),
    );
  }
}
