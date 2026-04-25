class CertificateModel {
  final int id;
  final String certificateId; // e.g. 'TDEMY-2026-0008-0001-24928'
  final int userId;
  final String userName;
  final int courseId;
  final String courseName;
  final String? courseCategory;
  final DateTime completionDate;

  const CertificateModel({
    required this.id,
    required this.certificateId,
    required this.userId,
    required this.userName,
    required this.courseId,
    required this.courseName,
    this.courseCategory,
    required this.completionDate,
  });

  factory CertificateModel.fromJson(Map<String, dynamic> json) {
    return CertificateModel(
      id: json['id'] as int? ?? 0,
      certificateId: json['certificateId'] as String? ?? '',
      userId: json['userId'] as int? ?? 0,
      userName: json['userName'] as String? ?? '',
      courseId: json['courseId'] as int? ?? 0,
      courseName: json['courseName'] as String? ?? '',
      courseCategory: json['courseCategory'] as String?,
      completionDate: json['completionDate'] != null
          ? DateTime.tryParse(json['completionDate'] as String) ??
              DateTime.now()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'certificateId': certificateId,
        'userId': userId,
        'userName': userName,
        'courseId': courseId,
        'courseName': courseName,
        'courseCategory': courseCategory,
        'completionDate': completionDate.toIso8601String(),
      };

  CertificateModel copyWith({
    int? id,
    String? certificateId,
    int? userId,
    String? userName,
    int? courseId,
    String? courseName,
    String? courseCategory,
    DateTime? completionDate,
  }) => CertificateModel(
    id: id ?? this.id,
    certificateId: certificateId ?? this.certificateId,
    userId: userId ?? this.userId,
    userName: userName ?? this.userName,
    courseId: courseId ?? this.courseId,
    courseName: courseName ?? this.courseName,
    courseCategory: courseCategory ?? this.courseCategory,
    completionDate: completionDate ?? this.completionDate,
  );
}
