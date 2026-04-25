import 'package:flutter/material.dart';
import '../data/models/dashboard_stats_model.dart';
import '../data/models/user_model.dart';
import '../data/models/course_model.dart';

class AdminDashboardProvider extends ChangeNotifier {
  DashboardStatsModel? _stats;
  List<UserModel> _recentUsers = [];
  List<CourseModel> _recentCourses = [];
  bool _isLoading = false;
  bool _hasError = false;
  String _errorMessage = '';

  DashboardStatsModel? get stats => _stats;
  List<UserModel> get recentUsers => _recentUsers;
  List<CourseModel> get recentCourses => _recentCourses;
  bool get isLoading => _isLoading;
  bool get hasError => _hasError;
  String get errorMessage => _errorMessage;

  Future<void> loadDashboard() async {
    _isLoading = true;
    _hasError = false;
    notifyListeners();

    try {
      // DUMMY DATA - using mock instead of API
      await Future.delayed(const Duration(milliseconds: 600));
      
      // Dummy stats
      _stats = const DashboardStatsModel(
        totalUsers: 150,
        totalCourses: 12,
        enrollments: 450,
        completionRate: 75.5,
        activeUsers: 89,
      );
      
      // Dummy recent users
      _recentUsers = [
        UserModel(
          id: 1,
          firstName: 'John',
          lastName: 'Doe',
          email: 'john@example.com',
          phone: '08123456789',
          role: 'student',
          status: 'active',
          bio: 'Active learning member',
          subscriptionStatus: 'active',
          subscriptionEnd: DateTime.now().add(const Duration(days: 30)),
          createdAt: DateTime.now().subtract(const Duration(days: 5)),
        ),
        UserModel(
          id: 2,
          firstName: 'Jane',
          lastName: 'Smith',
          email: 'jane@example.com',
          phone: '08987654321',
          role: 'student',
          status: 'active',
          bio: 'New member',
          subscriptionStatus: 'active',
          subscriptionEnd: DateTime.now().add(const Duration(days: 60)),
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
        ),
        UserModel(
          id: 3,
          firstName: 'Mike',
          lastName: 'Johnson',
          email: 'mike@example.com',
          phone: '08111111111',
          role: 'student',
          status: 'active',
          bio: 'Consistent learner',
          subscriptionStatus: 'active',
          subscriptionEnd: DateTime.now().add(const Duration(days: 15)),
          createdAt: DateTime.now().subtract(const Duration(days: 10)),
        ),
      ];
      
      // Dummy recent courses
      _recentCourses = [
        CourseModel(
          id: 1,
          title: 'Flutter Basics',
          description: 'Learn the fundamentals of Flutter development',
          category: 'Mobile',
          difficulty: 'beginner',
          status: 'published',
          coverImageUrl: 'https://via.placeholder.com/300x200?text=Flutter',
          previewVideoUrl: 'https://www.youtube.com/embed/dQw4w9WgXcQ',
          enrollmentsCount: 150,
          instructorName: 'John Doe',
          sections: const [],
          lessonsCount: 12,
          resourcesCount: 25,
          duration: '4 weeks',
        ),
        CourseModel(
          id: 2,
          title: 'Advanced Dart',
          description: 'Master advanced Dart programming concepts',
          category: 'Programming',
          difficulty: 'advanced',
          status: 'published',
          coverImageUrl: 'https://via.placeholder.com/300x200?text=Dart',
          previewVideoUrl: 'https://www.youtube.com/embed/dQw4w9WgXcQ',
          enrollmentsCount: 89,
          instructorName: 'Jane Smith',
          sections: const [],
          lessonsCount: 18,
          resourcesCount: 35,
          duration: '6 weeks',
        ),
        CourseModel(
          id: 3,
          title: 'Firebase Integration',
          description: 'Build real-time apps with Firebase',
          category: 'Backend',
          difficulty: 'intermediate',
          status: 'published',
          coverImageUrl: 'https://via.placeholder.com/300x200?text=Firebase',
          previewVideoUrl: 'https://www.youtube.com/embed/dQw4w9WgXcQ',
          enrollmentsCount: 120,
          instructorName: 'Mike Johnson',
          sections: const [],
          lessonsCount: 15,
          resourcesCount: 30,
          duration: '5 weeks',
        ),
      ];
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _hasError = true;
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }
}
