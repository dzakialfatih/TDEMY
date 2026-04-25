import '../models/user_model.dart';
import '../../core/constants/api_endpoints.dart';
import '../../core/errors/app_exception.dart';
import 'api_service.dart';

class UserService {
  static final UserService _instance = UserService._internal();
  final _apiService = ApiService();

  UserService._internal();

  factory UserService() {
    return _instance;
  }

  Future<List<UserModel>> getAllUsers({
    int page = 1,
    int limit = 10,
    String? search,
    String? role,
    String? status,
  }) async {
    try {
      final queryParams = {
        'page': page,
        'limit': limit,
        if (search != null && search.isNotEmpty) 'search': search,
        if (role != null && role.isNotEmpty) 'role': role,
        if (status != null && status.isNotEmpty) 'status': status,
      };

      final response = await _apiService.get(
        ApiEndpoints.adminUsers,
        queryParams: queryParams,
      );

      if (response is! Map<String, dynamic>) {
        throw AppException('Invalid response format');
      }

      final usersList = response['data'] as List<dynamic>?;
      if (usersList == null) return [];

      return usersList
          .map((user) => UserModel.fromJson(user as Map<String, dynamic>))
          .toList();
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException('Failed to fetch users: ${e.toString()}');
    }
  }

  Future<UserModel> getUserById(int id) async {
    try {
      final response = await _apiService.get(ApiEndpoints.adminUserById(id));

      if (response is! Map<String, dynamic>) {
        throw AppException('Invalid response format');
      }

      return UserModel.fromJson(response);
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException('Failed to fetch user: ${e.toString()}');
    }
  }

  Future<UserModel> updateUser(int id, Map<String, dynamic> data) async {
    try {
      final response = await _apiService.put(
        ApiEndpoints.adminUserEdit(id),
        data: data,
      );

      if (response is! Map<String, dynamic>) {
        throw AppException('Invalid response format');
      }

      return UserModel.fromJson(response);
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException('Failed to update user: ${e.toString()}');
    }
  }

  Future<void> deleteUser(int id) async {
    try {
      await _apiService.delete(ApiEndpoints.adminUserDelete(id));
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException('Failed to delete user: ${e.toString()}');
    }
  }
}
