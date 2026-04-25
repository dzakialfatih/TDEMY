class ApiEndpoints {
  ApiEndpoints._();

  // ============================================================
  // BASE URL — CONFIGURE THIS BEFORE USE
  // ============================================================
  static const String baseUrl = 'YOUR_API_BASE_URL_HERE';
  // Example production : 'https://api.tdemy.com/api/v1'
  // Example local Android: 'http://10.0.2.2:8080/api/v1'
  // Example local iOS    : 'http://localhost:8080/api/v1'

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String profile = '/auth/profile';
  static const String logout = '/auth/logout';

  // Courses (public)
  static const String courses = '/courses';
  static String courseById(int id) => '/courses/$id';

  // Enrollments (student)
  static const String enrollments = '/enrollments';
  static const String myEnrollments = '/enrollments/my';
  static String enrollmentProgress(int courseId) =>
      '/enrollments/$courseId/progress';
  static String markComplete(int enrollmentId) =>
      '/enrollments/$enrollmentId/complete';

  // Learning (student)
  static String lessonById(int courseId, int lessonId) =>
      '/learning/$courseId/$lessonId';
  static String courseSyllabus(int courseId) => '/learning/$courseId/syllabus';

  // Certificates (student)
  static const String certificates = '/certificates';
  static String certificateById(int id) => '/certificates/$id';

  // Subscriptions (student)
  static const String subscriptions = '/subscriptions';
  static const String currentSubscription = '/subscriptions/current';
  static const String subscriptionPlans = '/subscriptions/plans';

  // Admin — Dashboard
  static const String adminDashboard = '/admin/dashboard/stats';
  static const String adminRecentUsers = '/admin/users?sort=newest&limit=5';
  static const String adminRecentCourses =
      '/admin/courses?sort=newest&limit=5';

  // Admin — Users
  static const String adminUsers = '/admin/users';
  static String adminUserById(int id) => '/admin/users/$id';
  static String adminUserEdit(int id) => '/admin/users/$id';
  static String adminUserDelete(int id) => '/admin/users/$id';

  // Admin — Courses
  static const String adminCourses = '/admin/courses';
  static String adminCourseById(int id) => '/admin/courses/$id';
  static String adminPublishCourse(int id) => '/admin/courses/$id/publish';
  static String adminCoverImage(int id) => '/admin/courses/$id/cover';
  static String adminPreviewVideo(int id) => '/admin/courses/$id/preview';
  static String adminCourseSections(int id) => '/admin/courses/$id/sections';
  static String adminSectionLessons(int id) => '/admin/sections/$id/lessons';
  static String adminLessonById(int sectionId, int lessonId) =>
      '/admin/sections/$sectionId/lessons/$lessonId';
}
