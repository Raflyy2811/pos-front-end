import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/features/customers/data/datasources/customer_remote_datasource.dart';
import 'package:pos_flutter/features/customers/data/models/customer_model.dart';
import 'package:pos_flutter/features/customers/data/repositories/customer_repository_impl.dart';
import 'package:pos_flutter/shared/providers/dio_provider.dart';

// ── Repository ─────────────────────────────────────────────────────────────

final customerRemoteDataSourceProvider =
    Provider<CustomerRemoteDataSource>((ref) {
  return CustomerRemoteDataSourceImpl(ref.watch(dioProvider));
});

final customerRepositoryProvider =
    Provider<CustomerRepositoryImpl>((ref) {
  return CustomerRepositoryImpl(
      ref.watch(customerRemoteDataSourceProvider));
});

// ── Filter state ───────────────────────────────────────────────────────────

final customerQueryProvider = StateProvider<String>((ref) => '');
final customerPageProvider = StateProvider<int>((ref) => 1);

// ── Customer list ──────────────────────────────────────────────────────────

final customerListProvider =
    AsyncNotifierProvider<CustomerListNotifier, CustomerListResponse>(
  CustomerListNotifier.new,
);

class CustomerListNotifier
    extends AsyncNotifier<CustomerListResponse> {
  @override
  Future<CustomerListResponse> build() async {
    final query = ref.watch(customerQueryProvider);
    final page = ref.watch(customerPageProvider);

    return ref.watch(customerRepositoryProvider).getCustomers(
          query: query,
          page: page,
          limit: 20,
        );
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<bool> createCustomer(Map<String, dynamic> data) async {
    try {
      await ref.read(customerRepositoryProvider).createCustomer(data);
      ref.invalidateSelf();
      return true;
    } catch (_) {
      rethrow;
    }
  }

  Future<bool> updateCustomer(String id, Map<String, dynamic> data) async {
    try {
      await ref
          .read(customerRepositoryProvider)
          .updateCustomer(id, data);
      ref.invalidateSelf();
      return true;
    } catch (_) {
      rethrow;
    }
  }

  Future<bool> deleteCustomer(String id) async {
    try {
      await ref.read(customerRepositoryProvider).deleteCustomer(id);
      ref.invalidateSelf();
      return true;
    } catch (_) {
      rethrow;
    }
  }
}

// ── Selected customer transactions ─────────────────────────────────────────

final selectedCustomerIdProvider = StateProvider<String?>((ref) => null);

final customerTransactionsProvider = AsyncNotifierProvider
    .autoDispose<CustomerTransactionsNotifier,
        List<CustomerTransactionModel>>(
  CustomerTransactionsNotifier.new,
);

class CustomerTransactionsNotifier
    extends AutoDisposeAsyncNotifier<List<CustomerTransactionModel>> {
  @override
  Future<List<CustomerTransactionModel>> build() async {
    final id = ref.watch(selectedCustomerIdProvider);
    if (id == null) return [];
    return ref
        .watch(customerRepositoryProvider)
        .getCustomerTransactions(id);
  }
}