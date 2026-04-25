import 'package:flutter/material.dart';
import '../data/models/course_model.dart';

class CourseManagementProvider extends ChangeNotifier {
  List<CourseModel> _courses = [];
  CourseModel? _selectedCourse;
  List<dynamic> _currentCourseSections = [];
  bool _isLoading = false;
  bool _isLoadingCourse = false;
  bool _isSaving = false;
  bool _isSavingBasic = false;
  bool _isPublishing = false;
  bool _hasError = false;
  String _errorMessage = '';
  int _currentPage = 1;
  bool _hasMore = true;
  String _searchQuery = '';
  String? _selectedStatus;
  String? _selectedCategory;
  String? _selectedDifficulty;

  // Getters
  List<CourseModel> get courses => _courses;
  CourseModel? get selectedCourse => _selectedCourse;
  List<dynamic> get currentCourseSections => _currentCourseSections;
  bool get isLoading => _isLoading;
  bool get isLoadingCourse => _isLoadingCourse;
  bool get isSaving => _isSaving;
  bool get isSavingBasic => _isSavingBasic;
  bool get isPublishing => _isPublishing;
  bool get hasError => _hasError;
  String get errorMessage => _errorMessage;
  int get currentPage => _currentPage;
  bool get hasMore => _hasMore;
  String get searchQuery => _searchQuery;
  String? get selectedStatus => _selectedStatus;
  String? get selectedCategory => _selectedCategory;
  String? get selectedDifficulty => _selectedDifficulty;

  Future<void> fetchCourses({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _courses = [];
      _hasMore = true;
    }

    _isLoading = true;
    _hasError = false;
    notifyListeners();

    try {
      // DUMMY DATA - using mock instead of API
      await Future.delayed(const Duration(milliseconds: 500));
      
      final dummyCourses = [
        CourseModel(
          id: 1,
          title: 'Flutter Basics',
          description: 'Learn the fundamentals of Flutter development',
          category: 'Mobile',
          difficulty: 'beginner',
          status: 'published',
          coverImageUrl: 'https://via.placeholder.com/300x200?text=Flutter+Basics',
          previewVideoUrl: 'https://www.youtube.com/embed/dQw4w9WgXcQ',
          enrollmentsCount: 150,
          instructorName: 'John Doe',
          sections: const [],
          lessonsCount: 12,
          resourcesCount: 25,
          duration: '4 weeks',
        ),
        CourseModel(
          id: 2,
          title: 'Advanced Dart',
          description: 'Master advanced Dart programming concepts',
          category: 'Programming',
          difficulty: 'advanced',
          status: 'draft',
          coverImageUrl: 'https://via.placeholder.com/300x200?text=Advanced+Dart',
          previewVideoUrl: 'https://www.youtube.com/embed/dQw4w9WgXcQ',
          enrollmentsCount: 89,
          instructorName: 'Jane Smith',
          sections: const [],
          lessonsCount: 18,
          resourcesCount: 35,
          duration: '6 weeks',
        ),
        CourseModel(
          id: 3,
          title: 'Firebase Integration',
          description: 'Build real-time apps with Firebase',
          category: 'Backend',
          difficulty: 'intermediate',
          status: 'published',
          coverImageUrl: 'https://via.placeholder.com/300x200?text=Firebase',
          previewVideoUrl: 'https://www.youtube.com/embed/dQw4w9WgXcQ',
          enrollmentsCount: 120,
          instructorName: 'Mike Johnson',
          sections: const [],
          lessonsCount: 15,
          resourcesCount: 30,
          duration: '5 weeks',
        ),
      ];

      if (refresh) {
        _courses = dummyCourses;
      } else {
        _courses.addAll(dummyCourses);
      }

      _hasMore = false;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _hasError = true;
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMore() async {
    if (!_hasMore || _isLoading) return;
    _currentPage++;
    await fetchCourses();
  }

  Future<void> loadCourse(int id) async {
    _isLoadingCourse = true;
    _hasError = false;
    notifyListeners();

    try {
      // DUMMY DATA - using mock instead of API
      await Future.delayed(const Duration(milliseconds: 400));
      
      _selectedCourse = _courses.firstWhere(
        (course) => course.id == id,
        orElse: () => CourseModel(
          id: id,
          title: 'Course $id',
          description: 'This is a dummy course for testing',
          category: 'Programming',
          difficulty: 'intermediate',
          status: 'draft',
          coverImageUrl: 'https://via.placeholder.com/300x200?text=Course+$id',
          previewVideoUrl: 'https://www.youtube.com/embed/dQw4w9WgXcQ',
          enrollmentsCount: 0,
          instructorName: 'Instructor Name',
          sections: const [],
          lessonsCount: 0,
          resourcesCount: 0,
          duration: '0 weeks',
        ),
      );
      _currentCourseSections = _selectedCourse?.sections ?? [];
      _isLoadingCourse = false;
      notifyListeners();
    } catch (e) {
      _hasError = true;
      _errorMessage = e.toString();
      _isLoadingCourse = false;
      notifyListeners();
    }
  }

  Future<bool> publishCourse(int id) async {
    _isPublishing = true;
    notifyListeners();

    try {
      // DUMMY DATA - simulate API call
      await Future.delayed(const Duration(milliseconds: 300));
      
      // Optimistically update status
      final index = _courses.indexWhere((c) => c.id == id);
      if (index != -1) {
        final course = _courses[index];
        final newStatus = course.status == 'published' ? 'draft' : 'published';
        _courses[index] = course.copyWith(status: newStatus);
        
        if (_selectedCourse?.id == id) {
          _selectedCourse = _selectedCourse!.copyWith(status: newStatus);
        }
      }

      _isPublishing = false;
      notifyListeners();
      return true;
    } catch (e) {
      _hasError = true;
      _errorMessage = e.toString();
      _isPublishing = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteCourse(int id) async {
    try {
      // API call would go here
      // await _courseService.deleteCourse(id);

      // Remove from list
      _courses.removeWhere((c) => c.id == id);

      // Clear selected if it's the deleted one
      if (_selectedCourse?.id == id) {
        _selectedCourse = null;
      }

      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    fetchCourses(refresh: true);
  }

  void setStatus(String? status) {
    _selectedStatus = status;
    fetchCourses(refresh: true);
  }

  void setCategory(String? category) {
    _selectedCategory = category;
    fetchCourses(refresh: true);
  }

  void setDifficulty(String? difficulty) {
    _selectedDifficulty = difficulty;
    fetchCourses(refresh: true);
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedStatus = null;
    _selectedCategory = null;
    _selectedDifficulty = null;
    _currentPage = 1;
    _courses = [];
    _hasMore = true;
    fetchCourses();
  }
}
