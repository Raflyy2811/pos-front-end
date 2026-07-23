import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/features/products/data/datasources/product_remote_datasource.dart';
import 'package:pos_flutter/features/products/data/models/product_model.dart';
import 'package:pos_flutter/features/products/data/repositories/product_repository_impl.dart';
import 'package:pos_flutter/features/products/domain/repositories/product_repository.dart';
import 'package:pos_flutter/shared/providers/dio_provider.dart';

// ── Providers ──────────────────────────────────────────────────────────────

final productRemoteDataSourceProvider =
    Provider<ProductRemoteDataSource>((ref) {
  return ProductRemoteDataSourceImpl(ref.watch(dioProvider));
});

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepositoryImpl(ref.watch(productRemoteDataSourceProvider));
});

// ── Filter state ───────────────────────────────────────────────────────────

final productQueryProvider = StateProvider<String>((ref) => '');
final productCategoryFilterProvider = StateProvider<String?>((ref) => null);
final productShowInactiveProvider = StateProvider<bool>((ref) => false);
final productCurrentPageProvider = StateProvider<int>((ref) => 1);

// ── Products list ──────────────────────────────────────────────────────────

final productListProvider =
    AsyncNotifierProvider<ProductListNotifier, ProductListResponse>(
  ProductListNotifier.new,
);

class ProductListNotifier extends AsyncNotifier<ProductListResponse> {
  @override
  Future<ProductListResponse> build() async {
    final query = ref.watch(productQueryProvider);
    final categoryId = ref.watch(productCategoryFilterProvider);
    final showInactive = ref.watch(productShowInactiveProvider);
    final page = ref.watch(productCurrentPageProvider);

    return ref.watch(productRepositoryProvider).getProducts(
          query: query,
          categoryId: categoryId,
          isActive: showInactive ? null : true,
          page: page,
          limit: 20,
        );
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<bool> createProduct(Map<String, dynamic> data) async {
    try {
      await ref.read(productRepositoryProvider).createProduct(data);
      ref.invalidateSelf();
      return true;
    } catch (_) {
      rethrow;
    }
  }

  Future<bool> updateProduct(String id, Map<String, dynamic> data) async {
    try {
      await ref.read(productRepositoryProvider).updateProduct(id, data);
      ref.invalidateSelf();
      return true;
    } catch (_) {
      rethrow;
    }
  }

  Future<bool> deleteProduct(String id) async {
    try {
      await ref.read(productRepositoryProvider).deleteProduct(id);
      ref.invalidateSelf();
      return true;
    } catch (_) {
      rethrow;
    }
  }

  Future<bool> toggleActive(String id, bool currentStatus) async {
    return updateProduct(id, {'isActive': !currentStatus});
  }
}

// ── Categories ─────────────────────────────────────────────────────────────

final categoriesProvider =
    AsyncNotifierProvider<CategoriesNotifier, List<CategoryModel>>(
  CategoriesNotifier.new,
);

class CategoriesNotifier extends AsyncNotifier<List<CategoryModel>> {
  @override
  Future<List<CategoryModel>> build() async {
    return ref.watch(productRepositoryProvider).getCategories();
  }
}

// ── Low stock ──────────────────────────────────────────────────────────────

final lowStockProvider =
    AsyncNotifierProvider<LowStockNotifier, List<ProductModel>>(
  LowStockNotifier.new,
);

class LowStockNotifier extends AsyncNotifier<List<ProductModel>> {
  @override
  Future<List<ProductModel>> build() async {
    return ref.watch(productRepositoryProvider).getLowStockProducts();
  }
}
