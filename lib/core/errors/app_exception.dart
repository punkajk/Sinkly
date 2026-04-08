import 'package:dio/dio.dart';

abstract class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalError;

  const AppException({
    required this.message,
    this.code,
    this.originalError,
  });

  @override
  String toString() => message;
}

class NetworkException extends AppException {
  const NetworkException({
    required super.message,
    super.code,
    super.originalError,
  });

  factory NetworkException.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkException(
          message: 'Connection timed out. Please try again.',
          code: 'TIMEOUT',
        );
      case DioExceptionType.connectionError:
        return const NetworkException(
          message: 'No internet connection.',
          code: 'NO_CONNECTION',
        );
      case DioExceptionType.cancel:
        return const NetworkException(
          message: 'Request was cancelled.',
          code: 'CANCELLED',
        );
      case DioExceptionType.badResponse:
        return NetworkException._fromResponse(error.response);
      default:
        return NetworkException(
          message: error.message ?? 'An unexpected error occurred.',
          code: 'UNKNOWN',
          originalError: error,
        );
    }
  }

  factory NetworkException._fromResponse(Response? response) {
    final statusCode = response?.statusCode;
    final statusText = response?.statusMessage;

    switch (statusCode) {
      case 401:
        return const NetworkException(
          message: 'Unauthorized. Please check your token.',
          code: 'UNAUTHORIZED',
        );
      case 403:
        return const NetworkException(
          message: 'Access denied.',
          code: 'FORBIDDEN',
        );
      case 404:
        return const NetworkException(
          message: 'Resource not found.',
          code: 'NOT_FOUND',
        );
      case 409:
        return const NetworkException(
          message: 'Resource already exists.',
          code: 'CONFLICT',
        );
      case 500:
      case 502:
      case 503:
        return const NetworkException(
          message: 'Server error. Please try again later.',
          code: 'SERVER_ERROR',
        );
      default:
        return NetworkException(
          message: statusText ?? 'An error occurred.',
          code: 'HTTP_$statusCode',
        );
    }
  }
}

class ValidationException extends AppException {
  final Map<String, List<String>>? fieldErrors;

  const ValidationException({
    required super.message,
    this.fieldErrors,
    super.code = 'VALIDATION_ERROR',
  });
}

class StorageException extends AppException {
  const StorageException({
    required super.message,
    super.code = 'STORAGE_ERROR',
    super.originalError,
  });
}

class AuthException extends AppException {
  const AuthException({
    required super.message,
    super.code = 'AUTH_ERROR',
    super.originalError,
  });
}

class ServerConfigException extends AppException {
  const ServerConfigException({
    required super.message,
    super.code = 'SERVER_CONFIG_ERROR',
    super.originalError,
  });
}
