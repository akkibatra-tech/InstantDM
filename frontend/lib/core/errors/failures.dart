import 'package:dio/dio.dart';

abstract class Failure {
  final String message;
  final int? statusCode;

  const Failure(this.message, {this.statusCode});

  @override
  String toString() => 'Failure(message: $message, statusCode: $statusCode)';
}

class ServerFailure extends Failure {
  const ServerFailure(super.message, {super.statusCode});
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Network connection failed. Please check your internet connection.']);
}

class AuthFailure extends Failure {
  const AuthFailure([super.message = 'Authentication failed. Please login again.', super.statusCode = 401]);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Failed to access local storage cache.']);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message, {super.statusCode = 422});
}

/// Helper extension to map DioException into domain Failure
extension DioErrorMapper on DioException {
  Failure toFailure() {
    switch (type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return const NetworkFailure();

      case DioExceptionType.badResponse:
        final code = response?.statusCode;
        final data = response?.data;
        String errorMessage = 'A server error occurred.';

        if (data is Map && data.containsKey('detail')) {
          errorMessage = data['detail'].toString();
        } else if (data is Map && data.containsKey('message')) {
          errorMessage = data['message'].toString();
        }

        if (code == 401 || code == 403) {
          return AuthFailure(errorMessage, code);
        } else if (code == 422) {
          return ValidationFailure(errorMessage, statusCode: code);
        }
        return ServerFailure(errorMessage, statusCode: code);

      case DioExceptionType.cancel:
        return const ServerFailure('Request was cancelled.');

      default:
        return ServerFailure(message ?? 'An unexpected error occurred.');
    }
  }
}
