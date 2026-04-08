import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_constants.dart';
import '../errors/app_exception.dart';
import '../errors/result.dart';
import 'dio_client.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  final dio = ref.watch(dioProvider);
  return ApiClient(dio);
});

class ApiClient {
  final Dio _dio;

  ApiClient(this._dio);

  Future<Result<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? decoder,
  }) async {
    try {
      final response = await _dio.get<dynamic>(
        path,
        queryParameters: queryParameters,
      );
      return _handleResponse(response, decoder);
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<Result<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? decoder,
  }) async {
    try {
      final response = await _dio.post<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return _handleResponse(response, decoder);
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<Result<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? decoder,
  }) async {
    try {
      final response = await _dio.put<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return _handleResponse(response, decoder);
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<Result<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? decoder,
  }) async {
    try {
      final response = await _dio.delete<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return _handleResponse(response, decoder);
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  /// Verify server connection with given URL and token
  Future<Result<bool>> verifyServer(String url, String token) async {
    try {
      final dio = Dio(BaseOptions(
        baseUrl: url,
        connectTimeout: AppConstants.connectionTimeout,
        receiveTimeout: AppConstants.receiveTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      ));

      await dio.get(AppConstants.verifyEndpoint);
      return const Success(true);
    } on DioException catch (e) {
      final exception = NetworkException.fromDioError(e);
      return Failure(exception.message, exception.code);
    }
  }

  Result<T> _handleResponse<T>(Response response, T Function(dynamic)? decoder) {
    final data = response.data;

    if (decoder != null) {
      return Success(decoder(data));
    }

    return Success(data as T);
  }

  Result<T> _handleError<T>(DioException e) {
    if (e.error is NetworkException) {
      final exception = e.error as NetworkException;
      return Failure(exception.message, exception.code);
    }
    final exception = NetworkException.fromDioError(e);
    return Failure(exception.message, exception.code);
  }
}
