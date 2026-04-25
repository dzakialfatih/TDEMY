import '../models/dashboard_stats_model.dart';
import '../models/user_model.dart';
import '../models/course_model.dart';
import '../../core/constants/api_endpoints.dart';
import '../../core/errors/app_exception.dart';
import 'api_service.dart';

class AdminDashboardService {
  static final AdminDashboardService _instance =
      AdminDashboardService._internal();
  final _apiService = ApiService();

  AdminDashboardService._internal();

  factory AdminDashboardService() {
    return _instance;
  }

  Future<DashboardStatsModel> getStats() async {
    try {
      final response = await _apiService.get(ApiEndpoints.adminDashboard);

      if (response is! Map<String, dynamic>) {
        throw AppException('Invalid response format');
      }

      return DashboardStatsModel.fromJson(response);
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException('Failed to fetch dashboard stats: ${e.toString()}');
    }
  }

  Future<List<UserModel>> getRecentUsers() async {
    try {
      final response = await _apiService.get(ApiEndpoints.adminRecentUsers);

      if (response is! Map<String, dynamic>) {
        throw AppException('Invalid response format');
      }

      final usersList = response['data'] as List<dynamic>?;
      if (usersList == null) return [];

      return usersList
          .map((user) => UserModel.fromJson(user as Map<String, dynamic>))
          .toList();
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException('Failed to fetch recent users: ${e.toString()}');
    }
  }

  Future<List<CourseModel>> getRecentCourses() async {
    try {
      final response = await _apiService.get(ApiEndpoints.adminRecentCourses);

      if (response is! Map<String, dynamic>) {
        throw AppException('Invalid response format');
      }

      final coursesList = response['data'] as List<dynamic>?;
      if (coursesList == null) return [];

      return coursesList
          .map((course) => CourseModel.fromJson(course as Map<String, dynamic>))
          .toList();
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException('Failed to fetch recent courses: ${e.toString()}');
    }
  }
}
