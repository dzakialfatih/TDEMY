import 'section_model.dart';

class CourseModel {
  final int id;
  final String title;
  final String? description;
  final String? category;
  final String difficulty;
  final String status;
  final String? coverImageUrl;
  final String? previewVideoUrl;
  final int enrollmentsCount;
  final String? instructorName;
  final List<SectionModel> sections;
  final int lessonsCount;
  final int resourcesCount;
  final String? duration;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const CourseModel({
    required this.id,
    required this.title,
    this.description,
    this.category,
    required this.difficulty,
    required this.status,
    this.coverImageUrl,
    this.previewVideoUrl,
    required this.enrollmentsCount,
    this.instructorName,
    this.sections = const [],
    required this.lessonsCount,
    required this.resourcesCount,
    this.duration,
    this.createdAt,
    this.updatedAt,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      description: json['description'] as String?,
      category: json['category'] as String?,
      difficulty: json['difficulty'] as String? ?? 'beginner',
      status: json['status'] as String? ?? 'draft',
      coverImageUrl: json['coverImageUrl'] as String?,
      previewVideoUrl: json['previewVideoUrl'] as String?,
      enrollmentsCount: json['enrollmentsCount'] as int? ?? 0,
      instructorName: json['instructorName'] as String?,
      sections: (json['sections'] as List<dynamic>?)
          ?.map((section) => SectionModel.fromJson(section as Map<String, dynamic>))
          .toList() ??
          [],
      lessonsCount: json['lessonsCount'] as int? ?? 0,
      resourcesCount: json['resourcesCount'] as int? ?? 0,
      duration: json['duration'] as String?,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'] as String)
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'category': category,
        'difficulty': difficulty,
        'status': status,
        'coverImageUrl': coverImageUrl,
        'previewVideoUrl': previewVideoUrl,
        'enrollmentsCount': enrollmentsCount,
        'instructorName': instructorName,
        'sections': sections.map((section) => section.toJson()).toList(),
        'lessonsCount': lessonsCount,
        'resourcesCount': resourcesCount,
        'duration': duration,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };

  CourseModel copyWith({
    int? id,
    String? title,
    String? description,
    String? category,
    String? difficulty,
    String? status,
    String? coverImageUrl,
    String? previewVideoUrl,
    int? enrollmentsCount,
    String? instructorName,
    List<SectionModel>? sections,
    int? lessonsCount,
    int? resourcesCount,
    String? duration,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => CourseModel(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    category: category ?? this.category,
    difficulty: difficulty ?? this.difficulty,
    status: status ?? this.status,
    coverImageUrl: coverImageUrl ?? this.coverImageUrl,
    previewVideoUrl: previewVideoUrl ?? this.previewVideoUrl,
    enrollmentsCount: enrollmentsCount ?? this.enrollmentsCount,
    instructorName: instructorName ?? this.instructorName,
    sections: sections ?? this.sections,
    lessonsCount: lessonsCount ?? this.lessonsCount,
    resourcesCount: resourcesCount ?? this.resourcesCount,
    duration: duration ?? this.duration,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
