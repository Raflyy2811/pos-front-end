import 'package:pos_flutter/features/inventory/data/datasources/inventory_remote_datasource.dart';
import 'package:pos_flutter/features/inventory/data/models/inventory_model.dart';

class InventoryRepositoryImpl {
  final InventoryRemoteDataSource _remote;

  InventoryRepositoryImpl(this._remote);

  Future<StockSummaryModel> getStockSummary() => _remote.getStockSummary();

  Future<MutationListResponse> getStockMutations({
    String? productId,
    String? type,
    int page = 1,
    int limit = 30,
  }) =>
      _remote.getStockMutations(
        productId: productId,
        type: type,
        page: page,
        limit: limit,
      );

  Future<MutationListResponse> getProductStockHistory(
    String productId, {
    int page = 1,
    int limit = 20,
  }) =>
      _remote.getProductStockHistory(productId, page: page, limit: limit);

  Future<AdjustStockResultModel> adjustStock({
    required String productId,
    required String type,
    required int qty,
    String? notes,
  }) =>
      _remote.adjustStock(
        productId: productId,
        type: type,
        qty: qty,
        notes: notes,
      );
}
