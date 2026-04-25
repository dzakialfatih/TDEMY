import '../models/user_model.dart';
import '../../core/constants/api_endpoints.dart';
import '../../core/errors/app_exception.dart';
import 'api_service.dart';
import '../local/local_storage.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  final _apiService = ApiService();

  AuthService._internal();

  factory AuthService() {
    return _instance;
  }

  Future<UserModel> login(String email, String password) async {
    try {
      final response = await _apiService.post(
        ApiEndpoints.login,
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response is! Map<String, dynamic>) {
        throw AppException('Invalid response format');
      }

      final token = response['token'] as String?;
      final role = response['role'] as String?;
      final userId = response['userId'] as int?;

      if (token == null || token.isEmpty) {
        throw AppException('No auth token received');
      }

      await LocalStorage.saveToken(token);
      if (role != null) await LocalStorage.saveRole(role);
      if (userId != null) await LocalStorage.saveUserId(userId);

      final user = UserModel.fromJson(response['user'] as Map<String, dynamic>? ?? {});
      return user;
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException('Login failed: ${e.toString()}');
    }
  }

  Future<UserModel> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    String? phone,
  }) async {
    try {
      final response = await _apiService.post(
        ApiEndpoints.register,
        data: {
          'firstName': firstName,
          'lastName': lastName,
          'email': email,
          'password': password,
          'phone': phone,
        },
      );

      if (response is! Map<String, dynamic>) {
        throw AppException('Invalid response format');
      }

      final token = response['token'] as String?;
      final role = response['role'] as String?;
      final userId = response['userId'] as int?;

      if (token == null || token.isEmpty) {
        throw AppException('No auth token received');
      }

      await LocalStorage.saveToken(token);
      if (role != null) await LocalStorage.saveRole(role);
      if (userId != null) await LocalStorage.saveUserId(userId);

      final user = UserModel.fromJson(response['user'] as Map<String, dynamic>? ?? {});
      return user;
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException('Registration failed: ${e.toString()}');
    }
  }

  Future<UserModel> getProfile() async {
    try {
      final response = await _apiService.get(ApiEndpoints.profile);

      if (response is! Map<String, dynamic>) {
        throw AppException('Invalid response format');
      }

      return UserModel.fromJson(response);
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException('Failed to fetch profile: ${e.toString()}');
    }
  }

  Future<void> logout() async {
    try {
      await _apiService.post(ApiEndpoints.logout);
      await LocalStorage.clearAll();
    } catch (e) {
      // Still clear local storage even if API call fails
      await LocalStorage.clearAll();
    }
  }
}
