import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class CourseSyllabusScreen extends StatelessWidget {
  final int courseId;

  const CourseSyllabusScreen({Key? key, required this.courseId}) : super(key: key);

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.bgPage,
    appBar: AppBar(title: const Text('Course Syllabus')),
    body: Center(child: Text('Syllabus for Course $courseId')),
  );
}
