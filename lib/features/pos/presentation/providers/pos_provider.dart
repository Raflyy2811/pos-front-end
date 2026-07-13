import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/features/pos/data/datasources/pos_remote_datasource.dart';
import 'package:pos_flutter/features/pos/data/models/cart_item_model.dart';
import 'package:pos_flutter/features/pos/data/models/product_pos_model.dart';
import 'package:pos_flutter/features/pos/data/repositories/pos_repository_impl.dart';
import 'package:pos_flutter/features/pos/domain/entities/cart_entity.dart';
import 'package:pos_flutter/features/pos/domain/repositories/pos_repository.dart';
import 'package:pos_flutter/shared/providers/dio_provider.dart';

// ── Repository providers ───────────────────────────────────────────────────

final posRemoteDataSourceProvider = Provider<PosRemoteDataSource>((ref) {
  return PosRemoteDataSourceImpl(ref.watch(dioProvider));
});

final posRepositoryProvider = Provider<PosRepository>((ref) {
  return PosRepositoryImpl(ref.watch(posRemoteDataSourceProvider));
});

// ── Products provider ──────────────────────────────────────────────────────

final productSearchQueryProvider = StateProvider<String>((ref) => '');
final selectedCategoryProvider = StateProvider<String?>((ref) => null);

final posProductsProvider =
    AsyncNotifierProvider<PosProductsNotifier, List<ProductPosModel>>(
  PosProductsNotifier.new,
);

class PosProductsNotifier extends AsyncNotifier<List<ProductPosModel>> {
  @override
  Future<List<ProductPosModel>> build() async {
    final query = ref.watch(productSearchQueryProvider);
    final categoryId = ref.watch(selectedCategoryProvider);

    final result = await ref.watch(posRepositoryProvider).getProducts(
          query: query,
          categoryId: categoryId,
          limit: 100,
        );
    return result.data;
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}

// ── Transaction provider ───────────────────────────────────────────────────

final createTransactionProvider =
    AsyncNotifierProvider<CreateTransactionNotifier, TransactionResponseModel?>(
  CreateTransactionNotifier.new,
);

class CreateTransactionNotifier
    extends AsyncNotifier<TransactionResponseModel?> {
  @override
  Future<TransactionResponseModel?> build() async => null;

  Future<TransactionResponseModel?> submit({
    required CartSummary cart,
    required String paymentMethod,
    required double paidAmount,
    String? customerId,
    String? notes,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return ref.read(posRepositoryProvider).createTransaction(
            cart: cart,
            paymentMethod: paymentMethod,
            paidAmount: paidAmount,
            customerId: customerId,
            notes: notes,
          );
    });
    return state.valueOrNull;
  }

  void reset() {
    state = const AsyncData(null);
  }
}
