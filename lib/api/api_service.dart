import 'package:dio/dio.dart';

import 'api_error_handler.dart';
import 'api_exception.dart';

class ApiService {
  final Dio dio;

  ApiService(this.dio);

  Future<T> request<T>(Future<T> Function() apiCall) async {
    try {
      return await apiCall();
    } on DioException catch (e) {
      throw ApiException(ApiErrorHandler.getMessage(e));
    }
  }
}
