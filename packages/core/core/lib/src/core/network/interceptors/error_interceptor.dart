import 'package:dio/dio.dart';
import '../../error/exceptions.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw NetworkException('Connection timeout');
      
      case DioExceptionType.badResponse:
        final statusCode = err.response?.statusCode;
        final message = err.response?.data['message'] ?? 'Unknown error';
        
        switch (statusCode) {
          case 400:
            throw BadRequestException(message);
          case 401:
            throw UnauthorizedException(message);
          case 403:
            throw ForbiddenException(message);
          case 404:
            throw NotFoundException(message);
          case 500:
            throw ServerException(message);
          default:
            throw ServerException('Server error: $statusCode');
        }
      
      case DioExceptionType.cancel:
        throw CancelException('Request cancelled');
      
      case DioExceptionType.unknown:
        if (err.error.toString().contains('SocketException')) {
          throw NetworkException('No internet connection');
        }
        throw NetworkException('Unknown error occurred');
      
      default:
        throw NetworkException('Unknown error occurred');
    }
  }
}