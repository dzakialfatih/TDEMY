import 'package:flutter/material.dart';
import '../data/models/user_model.dart';

class UserManagementProvider extends ChangeNotifier {
  List<UserModel> _users = [];
  UserModel? _selectedUser;
  bool _isLoading = false;
  bool _isLoadingUser = false;
  bool _isSaving = false;
  bool _hasError = false;
  String _errorMessage = '';
  int _currentPage = 1;
  bool _hasMore = true;
  String _searchQuery = '';
  String? _selectedStatus;
  String? _selectedRole;

  // Getters
  List<UserModel> get users => _users;
  UserModel? get selectedUser => _selectedUser;
  bool get isLoading => _isLoading;
  bool get isLoadingUser => _isLoadingUser;
  bool get isSaving => _isSaving;
  bool get hasError => _hasError;
  String get errorMessage => _errorMessage;
  int get currentPage => _currentPage;
  bool get hasMore => _hasMore;
  String get searchQuery => _searchQuery;
  String? get selectedStatus => _selectedStatus;
  String? get selectedRole => _selectedRole;

  Future<void> fetchUsers({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _users = [];
      _hasMore = true;
    }

    _isLoading = true;
    _hasError = false;
    notifyListeners();

    try {
      // DUMMY DATA - using mock instead of API
      await Future.delayed(const Duration(milliseconds: 500));
      
      final dummyUsers = [
        UserModel(
          id: 1,
          firstName: 'John',
          lastName: 'Doe',
          email: 'john@example.com',
          phone: '08123456789',
          role: 'student',
          status: 'active',
          bio: 'Active learner',
          subscriptionStatus: 'active',
          subscriptionEnd: DateTime.now().add(const Duration(days: 30)),
          createdAt: DateTime.now().subtract(const Duration(days: 30)),
        ),
        UserModel(
          id: 2,
          firstName: 'Jane',
          lastName: 'Smith',
          email: 'jane@example.com',
          phone: '08987654321',
          role: 'student',
          status: 'active',
          bio: 'New member',
          subscriptionStatus: 'active',
          subscriptionEnd: DateTime.now().add(const Duration(days: 45)),
          createdAt: DateTime.now().subtract(const Duration(days: 15)),
        ),
        UserModel(
          id: 3,
          firstName: 'Mike',
          lastName: 'Johnson',
          email: 'mike@example.com',
          phone: '08111111111',
          role: 'student',
          status: 'active',
          bio: 'Consistent learner',
          subscriptionStatus: 'active',
          subscriptionEnd: DateTime.now().add(const Duration(days: 20)),
          createdAt: DateTime.now().subtract(const Duration(days: 60)),
        ),
        UserModel(
          id: 4,
          firstName: 'Sarah',
          lastName: 'Williams',
          email: 'sarah@example.com',
          phone: '08222222222',
          role: 'admin',
          status: 'active',
          bio: 'Administrator',
          subscriptionStatus: 'active',
          subscriptionEnd: DateTime.now().add(const Duration(days: 365)),
          createdAt: DateTime.now().subtract(const Duration(days: 120)),
        ),
        UserModel(
          id: 5,
          firstName: 'Alex',
          lastName: 'Brown',
          email: 'alex@example.com',
          phone: '08333333333',
          role: 'student',
          status: 'inactive',
          bio: 'Inactive user',
          subscriptionStatus: 'expired',
          subscriptionEnd: DateTime.now().subtract(const Duration(days: 10)),
          createdAt: DateTime.now().subtract(const Duration(days: 90)),
        ),
      ];

      if (refresh) {
        _users = dummyUsers;
      } else {
        _users.addAll(dummyUsers);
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
    await fetchUsers();
  }

  Future<void> loadUser(int id) async {
    _isLoadingUser = true;
    _hasError = false;
    notifyListeners();

    try {
      // DUMMY DATA - using mock instead of API
      await Future.delayed(const Duration(milliseconds: 400));
      
      _selectedUser = _users.firstWhere(
        (user) => user.id == id,
        orElse: () => UserModel(
          id: id,
          firstName: 'User',
          lastName: 'Name',
          email: 'user@example.com',
          phone: '08123456789',
          role: 'student',
          status: 'active',
          bio: 'User bio',
          subscriptionStatus: 'active',
          subscriptionEnd: DateTime.now().add(const Duration(days: 30)),
          createdAt: DateTime.now(),
        ),
      );
      _isLoadingUser = false;
      notifyListeners();
    } catch (e) {
      _hasError = true;
      _errorMessage = e.toString();
      _isLoadingUser = false;
      notifyListeners();
    }
  }

  Future<bool> updateUser(int id, Map<String, dynamic> data) async {
    _isSaving = true;
    _hasError = false;
    notifyListeners();

    try {
      // DUMMY DATA - simulate API call
      await Future.delayed(const Duration(milliseconds: 300));
      
      // Update selected user with new data
      if (_selectedUser?.id == id && _selectedUser != null) {
        _selectedUser = _selectedUser!.copyWith(
          firstName: data['firstName'] ?? _selectedUser!.firstName,
          lastName: data['lastName'] ?? _selectedUser!.lastName,
          phone: data['phone'] ?? _selectedUser!.phone,
          bio: data['bio'] ?? _selectedUser!.bio,
          status: data['status'] ?? _selectedUser!.status,
          role: data['role'] ?? _selectedUser!.role,
        );
      }

      // Update in list
      final index = _users.indexWhere((u) => u.id == id);
      if (index != -1) {
        _users[index] = _users[index].copyWith(
          firstName: data['firstName'],
          lastName: data['lastName'],
          phone: data['phone'],
          bio: data['bio'],
          status: data['status'],
          role: data['role'],
        );
      }

      _isSaving = false;
      notifyListeners();
      return true;
    } catch (e) {
      _hasError = true;
      _errorMessage = e.toString();
      _isSaving = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteUser(int id) async {
    try {
      // DUMMY DATA - simulate API call
      await Future.delayed(const Duration(milliseconds: 300));
      
      // Remove from list
      _users.removeWhere((u) => u.id == id);
      
      // Clear selected if it's the deleted one
      if (_selectedUser?.id == id) {
        _selectedUser = null;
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
    fetchUsers(refresh: true);
  }

  void setStatus(String? status) {
    _selectedStatus = status;
    fetchUsers(refresh: true);
  }

  void setRole(String? role) {
    _selectedRole = role;
    fetchUsers(refresh: true);
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedStatus = null;
    _selectedRole = null;
    _currentPage = 1;
    _users = [];
    _hasMore = true;
    fetchUsers();
  }
}
