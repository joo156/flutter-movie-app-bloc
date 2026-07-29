import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import 'api_constants.dart';

class DioClient {
  DioClient._();

  static Dio getClient() {
    Dio dio = Dio()
      ..options.baseUrl = ApiConstants.baseUrl
      ..options.method = 'GET'
      ..options.receiveTimeout = ApiConstants.timeOut
      ..options.connectTimeout = ApiConstants.timeOut
      ..options.queryParameters = {"language": "en-US", "page": 1}
      ..options.contentType = ContentType.json.toString()
      ..options.headers = {"accept": "application/json"}
      ..interceptors.addAll([AppInterceptor(), AuthInterceptor()]);

    return dio;
  }
}

class AuthInterceptor extends InterceptorsWrapper {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers["Authorization"] =
        "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI2NDUxZjRjZDRhZjZjZTFlNTAxNzc3MTNmZTIzMzJhNiIsIm5iZiI6MTc4NTI1NjAyMC42MjYsInN1YiI6IjZhNjhkODU0ODMyZDcxMTY4ODgxMjU5NSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.tz86aKaMvPe_FVI7pqltN3liZim_UHhE9ohNTL5jWus";

    debugPrint(options.headers["Authorization"]);

    handler.next(options);
  }
}

class AppInterceptor extends InterceptorsWrapper {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    debugPrint('''
========== REQUEST ==========
URL       : ${options.uri}
Endpoint  : ${options.path}
Method    : ${options.method}
Parameters: ${options.queryParameters}
=============================
''');

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    debugPrint('''
========== ERROR ==========
Type   : ${err.type}
Message: ${err.message}
===========================
''');

    handler.next(err);
  }
}
