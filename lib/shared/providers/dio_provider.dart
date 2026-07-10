import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/core/network/dio_client.dart';
import 'package:dio/dio.dart';

final dioClientProvider = Provider<DioClient>((ref) {
  return DioClient();
});

final dioProvider = Provider<Dio>((ref) {
  return ref.watch(dioClientProvider).dio;
});
