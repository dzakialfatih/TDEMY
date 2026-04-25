import 'course_model.dart';

class EnrollmentModel {
  final int id;
  final int courseId;
  final int userId;
  final String status; // 'in_progress', 'completed'
  final double progressPercent;
  final int completedLessons;
  final int totalLessons;
  final DateTime enrolledAt;
  final DateTime? completedAt;
  final CourseModel? course;

  const EnrollmentModel({
    required this.id,
    required this.courseId,
    required this.userId,
    required this.status,
    required this.progressPercent,
    required this.completedLessons,
    required this.totalLessons,
    required this.enrolledAt,
    this.completedAt,
    this.course,
  });

  factory EnrollmentModel.fromJson(Map<String, dynamic> json) {
    return EnrollmentModel(
      id: json['id'] as int? ?? 0,
      courseId: json['courseId'] as int? ?? 0,
      userId: json['userId'] as int? ?? 0,
      status: json['status'] as String? ?? 'in_progress',
      progressPercent: (json['progressPercent'] as num?)?.toDouble() ?? 0.0,
      completedLessons: json['completedLessons'] as int? ?? 0,
      totalLessons: json['totalLessons'] as int? ?? 0,
      enrolledAt: json['enrolledAt'] != null
          ? DateTime.tryParse(json['enrolledAt'] as String) ?? DateTime.now()
          : DateTime.now(),
      completedAt: json['completedAt'] != null
          ? DateTime.tryParse(json['completedAt'] as String)
          : null,
      course: json['course'] != null
          ? CourseModel.fromJson(json['course'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'courseId': courseId,
        'userId': userId,
        'status': status,
        'progressPercent': progressPercent,
        'completedLessons': completedLessons,
        'totalLessons': totalLessons,
        'enrolledAt': enrolledAt.toIso8601String(),
        'completedAt': completedAt?.toIso8601String(),
        'course': course?.toJson(),
      };

  EnrollmentModel copyWith({
    int? id,
    int? courseId,
    int? userId,
    String? status,
    double? progressPercent,
    int? completedLessons,
    int? totalLessons,
    DateTime? enrolledAt,
    DateTime? completedAt,
    CourseModel? course,
  }) => EnrollmentModel(
    id: id ?? this.id,
    courseId: courseId ?? this.courseId,
    userId: userId ?? this.userId,
    status: status ?? this.status,
    progressPercent: progressPercent ?? this.progressPercent,
    completedLessons: completedLessons ?? this.completedLessons,
    totalLessons: totalLessons ?? this.totalLessons,
    enrolledAt: enrolledAt ?? this.enrolledAt,
    completedAt: completedAt ?? this.completedAt,
    course: course ?? this.course,
  );
}
