import 'package:dio/dio.dart';
import 'package:pos_flutter/core/network/api_exception.dart';
import 'package:pos_flutter/features/pos/data/models/cart_item_model.dart';
import 'package:pos_flutter/features/pos/data/models/product_pos_model.dart';

abstract class PosRemoteDataSource {
  Future<PaginatedProductsModel> getProducts({
    String? query,
    String? categoryId,
    int page = 1,
    int limit = 50,
  });
  Future<ProductPosModel> getProductByBarcode(String barcode);
  Future<TransactionResponseModel> createTransaction({
    required List<Map<String, dynamic>> items,
    required String paymentMethod,
    required double paidAmount,
    String? customerId,
    double discountAmount = 0,
    double taxPercent = 0,
    String? notes,
  });
}

class PosRemoteDataSourceImpl implements PosRemoteDataSource {
  final Dio _dio;

  PosRemoteDataSourceImpl(this._dio);

  @override
  Future<PaginatedProductsModel> getProducts({
    String? query,
    String? categoryId,
    int page = 1,
    int limit = 50,
  }) async {
    try {
      final response = await _dio.get(
        '/api/v1/products',
        queryParameters: {
          if (query != null && query.isNotEmpty) 'q': query,
          if (categoryId != null) 'categoryId': categoryId,
          'page': page,
          'limit': limit,
          'isActive': true,
        },
      );
      return PaginatedProductsModel(
        data: (response.data['data'] as List)
            .map((e) => ProductPosModel.fromJson(e))
            .toList(),
        meta: MetaModel.fromJson(response.data['meta']),
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<ProductPosModel> getProductByBarcode(String barcode) async {
    try {
      final response = await _dio.get('/api/v1/products/barcode/$barcode');
      return ProductPosModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<TransactionResponseModel> createTransaction({
    required List<Map<String, dynamic>> items,
    required String paymentMethod,
    required double paidAmount,
    String? customerId,
    double discountAmount = 0,
    double taxPercent = 0,
    String? notes,
  }) async {
    try {
      final response = await _dio.post(
        '/api/v1/transactions',
        data: {
          'items': items,
          'paymentMethod': paymentMethod,
          'paidAmount': paidAmount,
          if (customerId != null) 'customerId': customerId,
          'discountAmount': discountAmount,
          'taxPercent': taxPercent,
          if (notes != null) 'notes': notes,
        },
      );
      return TransactionResponseModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
