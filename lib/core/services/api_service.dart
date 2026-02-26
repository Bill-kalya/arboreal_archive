import 'dart:convert';
import 'package:dio/dio.dart';
import '../constants/app_constants.dart';

class ApiService {
  late final Dio _dio;

  ApiService() {
    _dio = Dio(BaseOptions(
      baseUrl: AppConstants.baseUrl, // Use constant
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
      },
    ));

    // Optional: Log requests and responses (remove in production)
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));

    // Error handling interceptor
    _dio.interceptors.add(
      InterceptorsWrapper(
        onError: (DioException e, ErrorInterceptorHandler handler) {
          if (e.response?.statusCode == 404) {
            throw Exception('Resource not found');
          } else if (e.response?.statusCode == 500) {
            throw Exception('Server error');
          } else if (e.type == DioExceptionType.connectionTimeout) {
            throw Exception('Connection timeout');
          } else if (e.type == DioExceptionType.receiveTimeout) {
            throw Exception('Receive timeout');
          } else if (e.type == DioExceptionType.unknown) {
            throw Exception('Unexpected error: ${e.message}');
          }
          // Continue default error handling
          return handler.next(e);
        },
      ),
    );
  }

  Future<dynamic> get(String endpoint, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.get(endpoint, queryParameters: queryParameters);
      return response.data;
    } on DioException catch (e) {
      throw Exception('API Error: ${e.message}');
    }
  }

  /// Make a request to an absolute URL (outside of baseUrl)
  Future<dynamic> getAbsolute(String url, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await Dio().get(url, queryParameters: queryParameters);
      return response.data;
    } on DioException catch (e) {
      throw Exception('API Error: ${e.message}');
    }
  }
}
