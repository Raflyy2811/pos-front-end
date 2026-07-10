import 'package:dio/dio.dart';
import 'package:pos_flutter/core/errors/failures.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final List<String>? errors;

  const ApiException({
    required this.message,
    this.statusCode,
    this.errors,
  });

  factory ApiException.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException(
          message: 'Koneksi timeout. Periksa server backend.',
          statusCode: 408,
        );
      case DioExceptionType.connectionError:
        return const ApiException(
          message:
              'Tidak dapat terhubung ke server. Pastikan backend berjalan.',
          statusCode: 503,
        );
      case DioExceptionType.badResponse:
        return _parseResponse(error.response);
      default:
        return ApiException(
          message: error.message ?? 'Terjadi kesalahan',
        );
    }
  }

  static ApiException _parseResponse(Response? response) {
    if (response == null) {
      return const ApiException(message: 'Tidak ada response dari server');
    }

    final data = response.data;
    final message = data?['message'] ?? 'Terjadi kesalahan';
    final errors =
        data?['errors'] != null ? List<String>.from(data['errors']) : null;

    return ApiException(
      message: message,
      statusCode: response.statusCode,
      errors: errors,
    );
  }

  Failure toFailure() {
    if (statusCode == 401) return UnauthorizedFailure(message: message);
    if (statusCode == 404) return NotFoundFailure(message: message);
    if (statusCode == 400 || statusCode == 422) {
      return ValidationFailure(message: message, errors: errors);
    }
    if (statusCode != null && statusCode! >= 500) {
      return ServerFailure(message: message, statusCode: statusCode);
    }
    return NetworkFailure(message: message, statusCode: statusCode);
  }
}
