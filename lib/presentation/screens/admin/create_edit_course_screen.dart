import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class CreateEditCourseScreen extends StatelessWidget {
  final bool isEdit;
  final int? courseId;

  const CreateEditCourseScreen({
    Key? key,
    required this.isEdit,
    this.courseId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.bgPage,
    appBar: AppBar(title: Text(isEdit ? 'Edit Course' : 'Create Course')),
    body: Center(child: Text(isEdit ? 'Edit Course $courseId' : 'Create New Course')),
  );
}
