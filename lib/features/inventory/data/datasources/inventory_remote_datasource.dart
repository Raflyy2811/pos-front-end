import 'package:dio/dio.dart';
import 'package:pos_flutter/core/network/api_exception.dart';
import 'package:pos_flutter/features/inventory/data/models/inventory_model.dart';

abstract class InventoryRemoteDataSource {
  Future<StockSummaryModel> getStockSummary();
  Future<MutationListResponse> getStockMutations({
    String? productId,
    String? type,
    int page = 1,
    int limit = 30,
  });
  Future<MutationListResponse> getProductStockHistory(
    String productId, {
    int page = 1,
    int limit = 20,
  });
  Future<AdjustStockResultModel> adjustStock({
    required String productId,
    required String type,
    required int qty,
    String? notes,
  });
}

class InventoryRemoteDataSourceImpl implements InventoryRemoteDataSource {
  final Dio _dio;

  InventoryRemoteDataSourceImpl(this._dio);

  @override
  Future<StockSummaryModel> getStockSummary() async {
    try {
      final response = await _dio.get('/api/v1/inventory/summary');
      return StockSummaryModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<MutationListResponse> getStockMutations({
    String? productId,
    String? type,
    int page = 1,
    int limit = 30,
  }) async {
    try {
      final response = await _dio.get(
        '/api/v1/inventory/mutations',
        queryParameters: {
          if (productId != null) 'productId': productId,
          if (type != null) 'type': type,
          'page': page,
          'limit': limit,
        },
      );
      return MutationListResponse(
        data: (response.data['data'] as List)
            .map((e) => StockMutationModel.fromJson(e))
            .toList(),
        meta: MutationMeta.fromJson(response.data['meta']),
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<MutationListResponse> getProductStockHistory(
    String productId, {
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dio.get(
        '/api/v1/inventory/history/$productId',
        queryParameters: {'page': page, 'limit': limit},
      );
      // Backend returns {product, mutations, meta}
      final mutations = (response.data['data']['mutations'] as List)
          .map((e) => StockMutationModel.fromJson(e))
          .toList();
      final meta = MutationMeta.fromJson(response.data['data']['meta']);
      return MutationListResponse(data: mutations, meta: meta);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<AdjustStockResultModel> adjustStock({
    required String productId,
    required String type,
    required int qty,
    String? notes,
  }) async {
    try {
      final response = await _dio.post(
        '/api/v1/inventory/adjust',
        data: {
          'productId': productId,
          'type': type,
          'qty': qty,
          if (notes != null && notes.isNotEmpty) 'notes': notes,
        },
      );
      return AdjustStockResultModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
