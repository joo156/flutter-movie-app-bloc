import 'package:dio/dio.dart';

class ApiErrorHandler {
  static String getMessage(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
        return 'Connection timeout';

      case DioExceptionType.connectionError:
        return 'No internet connection';

      case DioExceptionType.badResponse:
        return _handleBadRequest(exception.response);

      default:
        return 'Something went wrong';
    }
  }

  static String _handleBadRequest(Response<dynamic>? response) {
    switch (response?.statusCode) {
      case 400:
        return 'Bad request';

      case 401:
        return 'Unauthorized';

      case 404:
        return 'Movie not found';

      case 500:
        return 'Server error';

      default:
        return response?.statusMessage ??
            response?.data.toString() ??
            'Unknown error';
    }
  }
}
