import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../providers/course_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../widgets/common/shimmer_card.dart';
import '../../widgets/common/empty_state_widget.dart';
import '../../widgets/common/error_state_widget.dart';

class CourseListScreen extends StatefulWidget {
  const CourseListScreen({Key? key}) : super(key: key);

  @override
  State<CourseListScreen> createState() => _CourseListScreenState();
}

class _CourseListScreenState extends State<CourseListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CourseProvider>().fetchCourses();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPage,
      appBar: AppBar(title: const Text('Courses')),
      body: Consumer<CourseProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading && provider.courses.isEmpty) {
            return const ShimmerList();
          }

          if (provider.hasError && provider.courses.isEmpty) {
            return ErrorStateWidget(
              message: provider.errorMessage,
              onRetry: () => provider.fetchCourses(refresh: true),
            );
          }

          if (provider.courses.isEmpty) {
            return EmptyStateWidget(
              title: 'No Courses Yet',
              subtitle: 'Check back later for new courses',
              icon: Icons.school_outlined,
              actionLabel: 'Refresh',
              onAction: () => provider.fetchCourses(refresh: true),
            );
          }

          return ListView.builder(
            itemCount: provider.courses.length + (provider.hasMore ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == provider.courses.length) {
                provider.loadMore();
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(AppDimens.paddingL),
                    child: CircularProgressIndicator.adaptive(),
                  ),
                );
              }

              final course = provider.courses[index];
              return Card(
                margin: const EdgeInsets.all(AppDimens.paddingL),
                child: ListTile(
                  title: Text(course.title),
                  subtitle: Text('${course.enrollmentsCount} students'),
                  onTap: () => context.go('/courses/${course.id}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
