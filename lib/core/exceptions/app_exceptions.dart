import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

/// Base exception for the app
abstract class AppException implements Exception {
  AppException({
    required this.message,
    this.code,
    this.originalException,
  });

  final String message;
  final String? code;
  final dynamic originalException;

  @override
  String toString() => message;
}

/// Network-related exceptions
class NetworkException extends AppException {
  NetworkException({
    required super.message,
    super.code,
    super.originalException,
  });

  /// Factory to create NetworkException from DioException
  factory NetworkException.fromDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode ?? 0;
        return NetworkException(
          message: _getErrorMessage(statusCode, error.response?.data),
          code: 'HTTP_$statusCode',
          originalException: error,
        );
      case DioExceptionType.connectionTimeout:
        return NetworkException(
          message: 'Connection timeout. Please check your internet connection.',
          code: 'CONNECTION_TIMEOUT',
          originalException: error,
        );
      case DioExceptionType.receiveTimeout:
        return NetworkException(
          message: 'Server response timeout. Please try again.',
          code: 'RECEIVE_TIMEOUT',
          originalException: error,
        );
      case DioExceptionType.sendTimeout:
        return NetworkException(
          message: 'Request timeout. Please try again.',
          code: 'SEND_TIMEOUT',
          originalException: error,
        );
      case DioExceptionType.connectionError:
        return NetworkException(
          message: 'No internet connection. Please check your connection.',
          code: 'NO_CONNECTION',
          originalException: error,
        );
      case DioExceptionType.unknown:
        return NetworkException(
          message: error.message ?? 'An unexpected error occurred.',
          code: 'UNKNOWN',
          originalException: error,
        );
      case DioExceptionType.badCertificate:
        return NetworkException(
          message: 'SSL certificate error. Please try again later.',
          code: 'BAD_CERTIFICATE',
          originalException: error,
        );
      case DioExceptionType.cancel:
        return NetworkException(
          message: 'Request cancelled.',
          code: 'REQUEST_CANCELLED',
          originalException: error,
        );
    }
  }

  static String _getErrorMessage(int statusCode, dynamic responseData) {
    switch (statusCode) {
      case 400:
        return 'Bad request. Please check your input.';
      case 401:
        return 'Unauthorized. Please login again.';
      case 403:
        return 'Forbidden. You do not have permission.';
      case 404:
        return 'Resource not found.';
      case 409:
        return 'This resource already exists.';
      case 422:
        return 'Validation failed. Please check your input.';
      case 429:
        return 'Too many requests. Please try again later.';
      case 500:
        return 'Server error. Please try again later.';
      case 502:
      case 503:
      case 504:
        return 'Server is temporarily unavailable. Please try again later.';
      default:
        if (responseData is Map && responseData['message'] is String) {
          return responseData['message'];
        }
        return 'An error occurred. Please try again.';
    }
  }
}

/// Authentication-related exceptions
class AuthException extends AppException {
  AuthException({
    required super.message,
    super.code,
    super.originalException,
  });
}

/// Validation-related exceptions
class ValidationException extends AppException {
  ValidationException({
    required super.message,
    super.code,
    super.originalException,
    this.fieldErrors,
  });

  final Map<String, String>? fieldErrors;
}

/// Cache-related exceptions
class CacheException extends AppException {
  CacheException({
    required super.message,
    super.code,
    super.originalException,
  });
}

/// Repository-related exceptions
class RepositoryException extends AppException {
  RepositoryException({
    required super.message,
    super.code,
    super.originalException,
  });
}

/// API Error Response Model
class ApiErrorResponse {

  ApiErrorResponse({
    this.statusCode,
    this.message,
    this.errors,
    this.timestamp,
  });

  factory ApiErrorResponse.fromJson(Map<String, dynamic> json) => ApiErrorResponse(
      statusCode: json['statusCode'] as int?,
      message: json['message'] as String?,
      errors: json['errors'] as Map<String, dynamic>?,
      timestamp: json['timestamp'] as String?,
    );
  final int? statusCode;
  final String? message;
  final Map<String, dynamic>? errors;
  final String? timestamp;

  @override
  String toString() => 'ApiErrorResponse(statusCode: $statusCode, message: $message)';
}

/// Exception handler utility
class ExceptionHandler {
  ExceptionHandler._();

  static final _logger = Logger();

  static AppException handle(dynamic exception) {
    if (exception is AppException) {
      return exception;
    } else if (exception is DioException) {
      return NetworkException.fromDioException(exception);
    } else if (exception is AuthException) {
      return exception;
    } else if (exception is ValidationException) {
      return exception;
    } else {
      return NetworkException(
        message: exception.toString(),
        code: 'UNKNOWN_ERROR',
        originalException: exception,
      );
    }
  }

  /// Gets user-friendly error message
  static String getUserMessage(AppException exception) {
    if (exception is NetworkException) {
      return exception.message;
    } else if (exception is AuthException) {
      return exception.message;
    } else if (exception is ValidationException) {
      return exception.message;
    } else {
      return 'An unexpected error occurred. Please try again.';
    }
  }

  /// Logs exception
  static void logException(AppException exception) => _logger.e(
    '❌ Exception: ${exception.runtimeType}',
    error: exception.message,
    stackTrace: StackTrace.current,
  );
}
