import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class MyLearningScreen extends StatelessWidget {
  const MyLearningScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.bgPage,
    appBar: AppBar(title: const Text('My Learning')),
    body: const Center(child: Text('My Learning Screen')),
  );
}
