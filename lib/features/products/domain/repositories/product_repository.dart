import 'package:pos_flutter/features/products/data/models/product_model.dart';

abstract interface class ProductRepository {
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
