import '../models/enrollment_model.dart';
import '../models/section_model.dart';
import '../../core/constants/api_endpoints.dart';
import '../../core/errors/app_exception.dart';
import 'api_service.dart';

class EnrollmentService {
  static final EnrollmentService _instance = EnrollmentService._internal();
  final _apiService = ApiService();

  EnrollmentService._internal();

  factory EnrollmentService() {
    return _instance;
  }

  Future<List<EnrollmentModel>> getMyEnrollments() async {
    try {
      final response = await _apiService.get(ApiEndpoints.myEnrollments);

      if (response is! Map<String, dynamic>) {
        throw AppException('Invalid response format');
      }

      final enrollmentsList = response['data'] as List<dynamic>?;
      if (enrollmentsList == null) return [];

      return enrollmentsList
          .map((enrollment) =>
              EnrollmentModel.fromJson(enrollment as Map<String, dynamic>))
          .toList();
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException('Failed to fetch enrollments: ${e.toString()}');
    }
  }

  Future<EnrollmentModel> enrollCourse(int courseId) async {
    try {
      final response = await _apiService.post(
        ApiEndpoints.enrollments,
        data: {'courseId': courseId},
      );

      if (response is! Map<String, dynamic>) {
        throw AppException('Invalid response format');
      }

      return EnrollmentModel.fromJson(response);
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException('Failed to enroll in course: ${e.toString()}');
    }
  }

  Future<EnrollmentModel> getEnrollmentProgress(int courseId) async {
    try {
      final response =
          await _apiService.get(ApiEndpoints.enrollmentProgress(courseId));

      if (response is! Map<String, dynamic>) {
        throw AppException('Invalid response format');
      }

      return EnrollmentModel.fromJson(response);
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException('Failed to fetch progress: ${e.toString()}');
    }
  }

  Future<List<SectionModel>> getCourseSyllabus(int courseId) async {
    try {
      final response = await _apiService.get(ApiEndpoints.courseSyllabus(courseId));

      if (response is! Map<String, dynamic>) {
        throw AppException('Invalid response format');
      }

      final sectionsList = response['sections'] as List<dynamic>?;
      if (sectionsList == null) return [];

      return sectionsList
          .map((section) =>
              SectionModel.fromJson(section as Map<String, dynamic>))
          .toList();
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException('Failed to fetch syllabus: ${e.toString()}');
    }
  }

  Future<void> markLessonComplete(int enrollmentId, int lessonId) async {
    try {
      await _apiService.post(
        ApiEndpoints.markComplete(enrollmentId),
        data: {'lessonId': lessonId},
      );
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException('Failed to mark lesson complete: ${e.toString()}');
    }
  }
}
