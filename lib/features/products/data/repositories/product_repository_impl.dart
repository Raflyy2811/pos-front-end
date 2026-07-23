import 'package:pos_flutter/features/products/data/datasources/product_remote_datasource.dart';
import 'package:pos_flutter/features/products/data/models/product_model.dart';
import 'package:pos_flutter/features/products/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource _remote;

  ProductRepositoryImpl(this._remote);

  @override
  Future<ProductListResponse> getProducts({
    String? query,
    String? categoryId,
    bool? isActive,
    int page = 1,
    int limit = 20,
  }) =>
      _remote.getProducts(
        query: query,
        categoryId: categoryId,
        isActive: isActive,
        page: page,
        limit: limit,
      );

  @override
  Future<ProductModel> getProductById(String id) => _remote.getProductById(id);

  @override
  Future<List<CategoryModel>> getCategories() => _remote.getCategories();

  @override
  Future<ProductModel> createProduct(Map<String, dynamic> data) =>
      _remote.createProduct(data);

  @override
  Future<ProductModel> updateProduct(String id, Map<String, dynamic> data) =>
      _remote.updateProduct(id, data);

  @override
  Future<void> deleteProduct(String id) => _remote.deleteProduct(id);

  @override
  Future<List<ProductModel>> getLowStockProducts() =>
      _remote.getLowStockProducts();
}
