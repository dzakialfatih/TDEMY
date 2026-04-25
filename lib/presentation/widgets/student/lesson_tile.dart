import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/lesson_model.dart';

class LessonTile extends StatelessWidget {
  final LessonModel lesson;
  final bool isCompleted;
  final VoidCallback? onTap;

  const LessonTile({
    Key? key,
    required this.lesson,
    this.isCompleted = false,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        isCompleted ? Icons.check_circle : Icons.play_circle_outline,
        color: isCompleted ? AppColors.success : AppColors.primary,
      ),
      title: Text(lesson.title),
      subtitle: Text(lesson.duration ?? '0:00'),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
