class DashboardStatsModel {
  final int totalUsers;
  final int totalCourses;
  final int enrollments;
  final double completionRate;
  final int activeUsers;

  const DashboardStatsModel({
    required this.totalUsers,
    required this.totalCourses,
    required this.enrollments,
    required this.completionRate,
    required this.activeUsers,
  });

  factory DashboardStatsModel.fromJson(Map<String, dynamic> json) {
    return DashboardStatsModel(
      totalUsers: json['totalUsers'] as int? ?? 0,
      totalCourses: json['totalCourses'] as int? ?? 0,
      enrollments: json['enrollments'] as int? ?? 0,
      completionRate: (json['completionRate'] as num?)?.toDouble() ?? 0.0,
      activeUsers: json['activeUsers'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'totalUsers': totalUsers,
        'totalCourses': totalCourses,
        'enrollments': enrollments,
        'completionRate': completionRate,
        'activeUsers': activeUsers,
      };

  DashboardStatsModel copyWith({
    int? totalUsers,
    int? totalCourses,
    int? enrollments,
    double? completionRate,
    int? activeUsers,
  }) => DashboardStatsModel(
    totalUsers: totalUsers ?? this.totalUsers,
    totalCourses: totalCourses ?? this.totalCourses,
    enrollments: enrollments ?? this.enrollments,
    completionRate: completionRate ?? this.completionRate,
    activeUsers: activeUsers ?? this.activeUsers,
  );
}
