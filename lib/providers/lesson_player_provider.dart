import 'package:flutter/material.dart';
import '../data/models/lesson_model.dart';
import '../data/models/section_model.dart';
import '../data/services/enrollment_service.dart';

class LessonPlayerProvider extends ChangeNotifier {
  final _enrollmentService = EnrollmentService();

  LessonModel? _currentLesson;
  List<SectionModel> _curriculum = [];
  double _progressPercent = 0.0;
  int _completedLessons = 0;
  int _totalLessons = 0;
  bool _isLoading = false;
  bool _isMarkingComplete = false;
  bool _justCompleted = false;
  bool _hasError = false;
  String _errorMessage = '';

  // Getters
  LessonModel? get currentLesson => _currentLesson;
  List<SectionModel> get curriculum => _curriculum;
  double get progressPercent => _progressPercent;
  int get completedLessons => _completedLessons;
  int get totalLessons => _totalLessons;
  bool get isLoading => _isLoading;
  bool get isMarkingComplete => _isMarkingComplete;
  bool get justCompleted => _justCompleted;
  bool get hasError => _hasError;
  String get errorMessage => _errorMessage;

  Future<void> loadLesson(int courseId, int lessonId) async {
    _isLoading = true;
    _hasError = false;
    notifyListeners();

    try {
      // Load syllabus to get curriculum and lesson
      _curriculum = await _enrollmentService.getCourseSyllabus(courseId);

      // Find the lesson
      for (final section in _curriculum) {
        for (final lesson in section.lessons) {
          if (lesson.id == lessonId) {
            _currentLesson = lesson;
            break;
          }
        }
      }

      // Count total lessons
      _totalLessons = _curriculum.fold<int>(
        0,
        (total, section) => total + section.lessons.length,
      );

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _hasError = true;
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadProgress(int courseId) async {
    try {
      final enrollment = await _enrollmentService.getEnrollmentProgress(courseId);
      _progressPercent = enrollment.progressPercent;
      _completedLessons = enrollment.completedLessons;
      _totalLessons = enrollment.totalLessons;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> markComplete(int enrollmentId, int lessonId) async {
    _isMarkingComplete = true;
    _justCompleted = false;
    notifyListeners();

    try {
      await _enrollmentService.markLessonComplete(enrollmentId, lessonId);
      
      // Update current lesson
      if (_currentLesson?.id == lessonId) {
        _justCompleted = true;
        _completedLessons++;
        
        // Update progress percent
        if (_totalLessons > 0) {
          _progressPercent = (_completedLessons / _totalLessons) * 100;
        }
      }

      _isMarkingComplete = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isMarkingComplete = false;
      notifyListeners();
    }
  }

  void resetJustCompleted() {
    _justCompleted = false;
    notifyListeners();
  }
}
