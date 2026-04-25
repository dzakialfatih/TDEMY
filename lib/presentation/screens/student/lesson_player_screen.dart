import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class LessonPlayerScreen extends StatelessWidget {
  final int courseId;
  final int lessonId;

  const LessonPlayerScreen({
    Key? key,
    required this.courseId,
    required this.lessonId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.bgPage,
    appBar: AppBar(title: const Text('Lesson')),
    body: Center(child: Text('Lesson $lessonId from Course $courseId')),
  );
}
