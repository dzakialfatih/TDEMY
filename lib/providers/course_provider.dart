import 'package:flutter/material.dart';
import '../data/models/course_model.dart';

import '../providers/auth_provider.dart';

class CourseProvider extends ChangeNotifier {
  List<CourseModel> _courses = [];
  CourseModel? _selectedCourse;
  bool _isLoading = false;
  bool _hasError = false;
  String _errorMessage = '';
  int _currentPage = 1;
  bool _hasMore = true;
  String _searchQuery = '';
  String? _selectedCategory;
  String? _selectedDifficulty;
  String? _selectedStatus;

  // Getters
  List<CourseModel> get courses => _courses;
  CourseModel? get selectedCourse => _selectedCourse;
  bool get isLoading => _isLoading;
  bool get hasError => _hasError;
  String get errorMessage => _errorMessage;
  int get currentPage => _currentPage;
  bool get hasMore => _hasMore;
  String get searchQuery => _searchQuery;
  String? get selectedCategory => _selectedCategory;
  String? get selectedDifficulty => _selectedDifficulty;
  String? get selectedStatus => _selectedStatus;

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
          status: 'published',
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
        CourseModel(
          id: 4,
          title: 'UI/UX Design Principles',
          description: 'Create beautiful and functional user interfaces',
          category: 'Design',
          difficulty: 'beginner',
          status: 'published',
          coverImageUrl: 'https://via.placeholder.com/300x200?text=UI+Design',
          previewVideoUrl: 'https://www.youtube.com/embed/dQw4w9WgXcQ',
          enrollmentsCount: 200,
          instructorName: 'Sarah Williams',
          sections: const [],
          lessonsCount: 20,
          resourcesCount: 40,
          duration: '8 weeks',
        ),
        CourseModel(
          id: 5,
          title: 'State Management with Provider',
          description: 'Master state management in Flutter',
          category: 'Mobile',
          difficulty: 'intermediate',
          status: 'published',
          coverImageUrl: 'https://via.placeholder.com/300x200?text=Provider',
          previewVideoUrl: 'https://www.youtube.com/embed/dQw4w9WgXcQ',
          enrollmentsCount: 110,
          instructorName: 'Alex Brown',
          sections: const [],
          lessonsCount: 14,
          resourcesCount: 28,
          duration: '4 weeks',
        ),
      ];

      if (refresh) {
        _courses = dummyCourses;
      } else {
        _courses.addAll(dummyCourses);
      }

      _hasMore = false; // No more pages for dummy data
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

  Future<void> selectCourse(int id) async {
    _isLoading = true;
    _hasError = false;
    notifyListeners();

    try {
      // DUMMY DATA - using mock instead of API
      await Future.delayed(const Duration(milliseconds: 400));
      
      // Find from existing courses or create dummy
      _selectedCourse = _courses.firstWhere(
        (course) => course.id == id,
        orElse: () => CourseModel(
          id: id,
          title: 'Course $id',
          description: 'This is a dummy course for testing',
          category: 'Programming',
          difficulty: 'intermediate',
          status: 'published',
          coverImageUrl: 'https://via.placeholder.com/300x200?text=Course+$id',
          previewVideoUrl: 'https://www.youtube.com/embed/dQw4w9WgXcQ',
          enrollmentsCount: 150,
          instructorName: 'Instructor Name',
          sections: const [],
          lessonsCount: 15,
          resourcesCount: 30,
          duration: '5 weeks',
        ),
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

  void setSearchQuery(String query) {
    _searchQuery = query;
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

  void setStatus(String? status) {
    _selectedStatus = status;
    fetchCourses(refresh: true);
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedCategory = null;
    _selectedDifficulty = null;
    _selectedStatus = null;
    _currentPage = 1;
    _courses = [];
    _hasMore = true;
    fetchCourses();
  }

  void updateAuth(AuthProvider authProvider) {
    // This can be used to react to auth changes if needed
  }
}
