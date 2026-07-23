import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/features/inventory/data/datasources/inventory_remote_datasource.dart';
import 'package:pos_flutter/features/inventory/data/models/inventory_model.dart';
import 'package:pos_flutter/features/inventory/data/repositories/inventory_repository_impl.dart';
import 'package:pos_flutter/shared/providers/dio_provider.dart';

// ── Repository ─────────────────────────────────────────────────────────────

final inventoryRemoteDataSourceProvider =
    Provider<InventoryRemoteDataSource>((ref) {
  return InventoryRemoteDataSourceImpl(ref.watch(dioProvider));
});

final inventoryRepositoryProvider = Provider<InventoryRepositoryImpl>((ref) {
  return InventoryRepositoryImpl(ref.watch(inventoryRemoteDataSourceProvider));
});

// ── Stock Summary ──────────────────────────────────────────────────────────

final stockSummaryProvider =
    AsyncNotifierProvider<StockSummaryNotifier, StockSummaryModel>(
  StockSummaryNotifier.new,
);

class StockSummaryNotifier extends AsyncNotifier<StockSummaryModel> {
  @override
  Future<StockSummaryModel> build() async {
    return ref.watch(inventoryRepositoryProvider).getStockSummary();
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}

// ── Mutations filter state ─────────────────────────────────────────────────

final mutationTypeFilterProvider = StateProvider<String?>((ref) => null);
final mutationPageProvider = StateProvider<int>((ref) => 1);

// ── Mutations list ─────────────────────────────────────────────────────────

final stockMutationsProvider =
    AsyncNotifierProvider<StockMutationsNotifier, MutationListResponse>(
  StockMutationsNotifier.new,
);

class StockMutationsNotifier extends AsyncNotifier<MutationListResponse> {
  @override
  Future<MutationListResponse> build() async {
    final type = ref.watch(mutationTypeFilterProvider);
    final page = ref.watch(mutationPageProvider);

    return ref.watch(inventoryRepositoryProvider).getStockMutations(
          type: type,
          page: page,
          limit: 30,
        );
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}

// ── Adjust Stock ───────────────────────────────────────────────────────────

final adjustStockProvider =
    AsyncNotifierProvider<AdjustStockNotifier, AdjustStockResultModel?>(
  AdjustStockNotifier.new,
);

class AdjustStockNotifier extends AsyncNotifier<AdjustStockResultModel?> {
  @override
  Future<AdjustStockResultModel?> build() async => null;

  Future<AdjustStockResultModel?> adjust({
    required String productId,
    required String type,
    required int qty,
    String? notes,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return ref.read(inventoryRepositoryProvider).adjustStock(
            productId: productId,
            type: type,
            qty: qty,
            notes: notes,
          );
    });

    if (state.hasValue && state.value != null) {
      // Refresh summary & mutations
      ref.invalidate(stockSummaryProvider);
      ref.invalidate(stockMutationsProvider);
    }

    return state.valueOrNull;
  }

  void reset() => state = const AsyncData(null);
}
