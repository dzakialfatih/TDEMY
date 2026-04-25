import '../models/course_model.dart';
import '../../core/constants/api_endpoints.dart';
import '../../core/errors/app_exception.dart';
import 'api_service.dart';

class CourseService {
  static final CourseService _instance = CourseService._internal();
  final _apiService = ApiService();

  CourseService._internal();

  factory CourseService() {
    return _instance;
  }

  Future<List<CourseModel>> getAllCourses({
    int page = 1,
    int limit = 10,
    String? category,
    String? difficulty,
    String? search,
  }) async {
    try {
      final queryParams = {
        'page': page,
        'limit': limit,
        if (category != null && category.isNotEmpty) 'category': category,
        if (difficulty != null && difficulty.isNotEmpty) 'difficulty': difficulty,
        if (search != null && search.isNotEmpty) 'search': search,
      };

      final response = await _apiService.get(
        ApiEndpoints.courses,
        queryParams: queryParams,
      );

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
      throw AppException('Failed to fetch courses: ${e.toString()}');
    }
  }

  Future<CourseModel> getCourseById(int id) async {
    try {
      final response = await _apiService.get(ApiEndpoints.courseById(id));

      if (response is! Map<String, dynamic>) {
        throw AppException('Invalid response format');
      }

      return CourseModel.fromJson(response);
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException('Failed to fetch course: ${e.toString()}');
    }
  }
}
