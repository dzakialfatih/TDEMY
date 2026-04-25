import 'lesson_model.dart';

class SectionModel {
  final int id;
  final int courseId;
  final String title;
  final int order;
  final List<LessonModel> lessons;

  const SectionModel({
    required this.id,
    required this.courseId,
    required this.title,
    required this.order,
    this.lessons = const [],
  });

  factory SectionModel.fromJson(Map<String, dynamic> json) {
    return SectionModel(
      id: json['id'] as int? ?? 0,
      courseId: json['courseId'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      order: json['order'] as int? ?? 0,
      lessons: (json['lessons'] as List<dynamic>?)
          ?.map((lesson) =>
              LessonModel.fromJson(lesson as Map<String, dynamic>))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'courseId': courseId,
        'title': title,
        'order': order,
        'lessons': lessons.map((lesson) => lesson.toJson()).toList(),
      };

  SectionModel copyWith({
    int? id,
    int? courseId,
    String? title,
    int? order,
    List<LessonModel>? lessons,
  }) => SectionModel(
    id: id ?? this.id,
    courseId: courseId ?? this.courseId,
    title: title ?? this.title,
    order: order ?? this.order,
    lessons: lessons ?? this.lessons,
  );
}
