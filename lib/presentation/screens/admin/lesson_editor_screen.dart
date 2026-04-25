import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class LessonEditorScreen extends StatelessWidget {
  final int lessonId;

  const LessonEditorScreen({Key? key, required this.lessonId}) : super(key: key);

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.bgPage,
    appBar: AppBar(title: const Text('Edit Lesson')),
    body: Center(child: Text('Edit Lesson $lessonId')),
  );
}
