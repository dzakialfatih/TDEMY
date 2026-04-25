import 'package:flutter/material.dart';
import '../data/models/user_model.dart';
import '../data/services/auth_service.dart';
import '../data/local/local_storage.dart';

class AuthProvider extends ChangeNotifier {
  final _authService = AuthService();

  UserModel? _user;
  bool _isLoading = false;
  String? _error;
  bool _isAuthenticated = false;
  String _role = 'guest'; // 'guest', 'student', 'admin'

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _isAuthenticated;
  String get role => _role;
  bool get isAdmin => _role == 'admin';

  Future<void> checkAuth() async {
    try {
      final token = await LocalStorage.getToken();
      if (token == null) {
        _isAuthenticated = false;
        notifyListeners();
        return;
      }

      final role = await LocalStorage.getRole();
      _role = role ?? 'student';
      _isAuthenticated = true;
      notifyListeners();

      // Load profile in background
      await loadProfile();
    } catch (e) {
      _isAuthenticated = false;
      notifyListeners();
    }
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // DUMMY DATA - using mock instead of API
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Determine role based on email
      String roleType = 'student';
      if (email.contains('admin')) {
        roleType = 'admin';
      }
      
      _user = UserModel(
        id: 1,
        firstName: 'John',
        lastName: 'Doe',
        email: email,
        phone: '08123456789',
        role: roleType,
        status: 'active',
        bio: 'This is a test user account',
        subscriptionStatus: 'active',
        subscriptionEnd: DateTime.now().add(const Duration(days: 30)),
        createdAt: DateTime.now(),
      );
      
      // Save dummy token
      await LocalStorage.saveToken('dummy_token_12345');
      await LocalStorage.saveRole(roleType);
      
      _isAuthenticated = true;
      _role = roleType;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isAuthenticated = false;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    String? phone,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // DUMMY DATA - using mock instead of API
      await Future.delayed(const Duration(milliseconds: 500));
      
      _user = UserModel(
        id: 2,
        firstName: firstName,
        lastName: lastName,
        email: email,
        phone: phone ?? '08123456789',
        role: 'student',
        status: 'active',
        bio: 'New user',
        subscriptionStatus: 'active',
        subscriptionEnd: DateTime.now().add(const Duration(days: 30)),
        createdAt: DateTime.now(),
      );
      
      await LocalStorage.saveToken('dummy_token_12345');
      await LocalStorage.saveRole('student');
      
      _isAuthenticated = true;
      _role = 'student';
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isAuthenticated = false;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> loadProfile() async {
    try {
      // DUMMY DATA - using mock instead of API
      await Future.delayed(const Duration(milliseconds: 300));
      
      if (_user == null) {
        _user = UserModel(
          id: 1,
          firstName: 'John',
          lastName: 'Doe',
          email: 'john@example.com',
          phone: '08123456789',
          role: _role,
          status: 'active',
          bio: 'Dummy test user',
          subscriptionStatus: 'active',
          subscriptionEnd: DateTime.now().add(const Duration(days: 30)),
          createdAt: DateTime.now(),
        );
      }
      if (_user != null) {
        _role = _user!.role;
        _isAuthenticated = true;
      }
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> logout() async {
    try {
      await _authService.logout();
    } catch (e) {
      // Continue logout even if API call fails
    }
    _user = null;
    _isAuthenticated = false;
    _role = 'guest';
    _error = null;
    notifyListeners();
  }
}
