class LessonModel {
  final int id;
  final int sectionId;
  final String title;
  final String? description;
  final String type; // 'video', 'hands-on', 'document'
  final String? videoUrl;
  final String? duration;
  final int order;
  final bool hasContent;

  const LessonModel({
    required this.id,
    required this.sectionId,
    required this.title,
    this.description,
    required this.type,
    this.videoUrl,
    this.duration,
    required this.order,
    required this.hasContent,
  });

  factory LessonModel.fromJson(Map<String, dynamic> json) {
    return LessonModel(
      id: json['id'] as int? ?? 0,
      sectionId: json['sectionId'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      description: json['description'] as String?,
      type: json['type'] as String? ?? 'video',
      videoUrl: json['videoUrl'] as String?,
      duration: json['duration'] as String?,
      order: json['order'] as int? ?? 0,
      hasContent: json['hasContent'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'sectionId': sectionId,
        'title': title,
        'description': description,
        'type': type,
        'videoUrl': videoUrl,
        'duration': duration,
        'order': order,
        'hasContent': hasContent,
      };

  LessonModel copyWith({
    int? id,
    int? sectionId,
    String? title,
    String? description,
    String? type,
    String? videoUrl,
    String? duration,
    int? order,
    bool? hasContent,
  }) => LessonModel(
    id: id ?? this.id,
    sectionId: sectionId ?? this.sectionId,
    title: title ?? this.title,
    description: description ?? this.description,
    type: type ?? this.type,
    videoUrl: videoUrl ?? this.videoUrl,
    duration: duration ?? this.duration,
    order: order ?? this.order,
    hasContent: hasContent ?? this.hasContent,
  );
}
