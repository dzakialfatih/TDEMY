import 'package:dio/dio.dart';
import '../../core/constants/api_endpoints.dart';
import '../../core/errors/app_exception.dart';
import '../local/local_storage.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();

  late final Dio _dio;

  ApiService._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        contentType: Headers.jsonContentType,
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          try {
            final token = await LocalStorage.getToken();
            if (token != null) {
              options.headers['Authorization'] = 'Bearer $token';
            }
          } catch (e) {
            // Ignore errors in getting token
          }
          return handler.next(options);
        },
        onResponse: (response, handler) => handler.next(response),
        onError: (error, handler) {
          String message = 'An error occurred';
          int? statusCode;

          if (error.response != null) {
            statusCode = error.response?.statusCode;
            final data = error.response?.data;
            if (data is Map<String, dynamic> && data.containsKey('message')) {
              message = data['message'] as String? ?? message;
            } else {
              message = error.message ?? message;
            }
          } else {
            message = error.message ?? 'Network error';
          }

          return handler.reject(
            DioException(
              requestOptions: error.requestOptions,
              message: message,
              type: error.type,
              error: AppException(message, statusCode: statusCode),
            ),
          );
        },
      ),
    );
  }

  factory ApiService() {
    return _instance;
  }

  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: queryParams,
      );
      return response.data;
    } on DioException catch (e) {
      throw AppException(
        e.error is AppException
            ? (e.error as AppException).message
            : e.message ?? 'Failed to fetch data',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<dynamic> post(
    String path, {
    dynamic data,
  }) async {
    try {
      final response = await _dio.post(path, data: data);
      return response.data;
    } on DioException catch (e) {
      throw AppException(
        e.error is AppException
            ? (e.error as AppException).message
            : e.message ?? 'Failed to post data',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<dynamic> put(
    String path, {
    dynamic data,
  }) async {
    try {
      final response = await _dio.put(path, data: data);
      return response.data;
    } on DioException catch (e) {
      throw AppException(
        e.error is AppException
            ? (e.error as AppException).message
            : e.message ?? 'Failed to update data',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<dynamic> delete(String path) async {
    try {
      final response = await _dio.delete(path);
      return response.data;
    } on DioException catch (e) {
      throw AppException(
        e.error is AppException
            ? (e.error as AppException).message
            : e.message ?? 'Failed to delete data',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<dynamic> uploadFile(String path, FormData formData) async {
    try {
      final response = await _dio.post(path, data: formData);
      return response.data;
    } on DioException catch (e) {
      throw AppException(
        e.error is AppException
            ? (e.error as AppException).message
            : e.message ?? 'Failed to upload file',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
