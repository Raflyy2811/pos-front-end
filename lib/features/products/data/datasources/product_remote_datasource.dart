import 'package:dio/dio.dart';
import 'package:pos_flutter/core/network/api_exception.dart';
import 'package:pos_flutter/features/products/data/models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<ProductListResponse> getProducts({
    String? query,
    String? categoryId,
    bool? isActive,
    int page = 1,
    int limit = 20,
  });
  Future<ProductModel> getProductById(String id);
  Future<List<CategoryModel>> getCategories();
  Future<ProductModel> createProduct(Map<String, dynamic> data);
  Future<ProductModel> updateProduct(String id, Map<String, dynamic> data);
  Future<void> deleteProduct(String id);
  Future<List<ProductModel>> getLowStockProducts();
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final Dio _dio;

  ProductRemoteDataSourceImpl(this._dio);

  @override
  Future<ProductListResponse> getProducts({
    String? query,
    String? categoryId,
    bool? isActive,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dio.get(
        '/api/v1/products',
        queryParameters: {
          if (query != null && query.isNotEmpty) 'q': query,
          if (categoryId != null) 'categoryId': categoryId,
          if (isActive != null) 'isActive': isActive,
          'page': page,
          'limit': limit,
        },
      );
      return ProductListResponse(
        data: (response.data['data'] as List)
            .map((e) => ProductModel.fromJson(e))
            .toList(),
        meta: ProductMeta.fromJson(response.data['meta']),
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<ProductModel> getProductById(String id) async {
    try {
      final response = await _dio.get('/api/v1/products/$id');
      return ProductModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await _dio.get('/api/v1/categories');
      return (response.data['data'] as List)
          .map((e) => CategoryModel.fromJson(e))
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<ProductModel> createProduct(Map<String, dynamic> data) async {
    try {
      final response = await _dio.post('/api/v1/products', data: data);
      return ProductModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<ProductModel> updateProduct(
      String id, Map<String, dynamic> data) async {
    try {
      final response = await _dio.put('/api/v1/products/$id', data: data);
      return ProductModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<void> deleteProduct(String id) async {
    try {
      await _dio.delete('/api/v1/products/$id');
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<List<ProductModel>> getLowStockProducts() async {
    try {
      final response = await _dio.get('/api/v1/products/low-stock');
      return (response.data['data'] as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
