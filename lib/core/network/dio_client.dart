import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'package:pos_flutter/core/config/app_config.dart';
import 'package:pos_flutter/core/network/auth_interceptor.dart';
import 'package:pos_flutter/core/storage/token_storage.dart';

class DioClient {
  late final Dio dio;

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.apiBaseUrl,
        connectTimeout:
            const Duration(milliseconds: AppConfig.connectTimeoutMs),
        receiveTimeout:
            const Duration(milliseconds: AppConfig.receiveTimeoutMs),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.addAll([
      AuthInterceptor(TokenStorage.instance, dio),
      LogInterceptor(
        requestBody: false,
        responseBody: false,
        logPrint: (o) => debugPrint(o.toString()),
      ),
    ]);
  }
}
