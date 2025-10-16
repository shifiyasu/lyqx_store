import 'package:dio/dio.dart';

class NetworkException implements Exception {
  final String message;

  NetworkException(this.message);

  factory NetworkException.fromDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return NetworkException('Request timeout. Please try again.');
      case DioExceptionType.badResponse:
        final status = e.response?.statusCode;
        switch (status) {
          case 400:
            return NetworkException('Bad request.');
          case 401:
            return NetworkException('Unauthorized.');
          case 403:
            return NetworkException('Forbidden.');
          case 404:
            return NetworkException('Not found.');
          case 500:
            return NetworkException('Server error.');
          default:
            return NetworkException('Unknown error: $status');
        }
      case DioExceptionType.cancel:
        return NetworkException('Request cancelled.');
      default:
        return NetworkException('No internet connection.');
    }
  }

  @override
  String toString() => message;
}
