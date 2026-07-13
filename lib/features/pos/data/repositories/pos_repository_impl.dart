import 'package:pos_flutter/features/pos/data/datasources/pos_remote_datasource.dart';
import 'package:pos_flutter/features/pos/data/models/cart_item_model.dart';
import 'package:pos_flutter/features/pos/data/models/product_pos_model.dart';
import 'package:pos_flutter/features/pos/domain/entities/cart_entity.dart';
import 'package:pos_flutter/features/pos/domain/repositories/pos_repository.dart';

class PosRepositoryImpl implements PosRepository {
  final PosRemoteDataSource _remote;

  PosRepositoryImpl(this._remote);

  @override
  Future<PaginatedProductsModel> getProducts({
    String? query,
    String? categoryId,
    int page = 1,
    int limit = 50,
  }) =>
      _remote.getProducts(
        query: query,
        categoryId: categoryId,
        page: page,
        limit: limit,
      );

  @override
  Future<ProductPosModel> getProductByBarcode(String barcode) =>
      _remote.getProductByBarcode(barcode);

  @override
  Future<TransactionResponseModel> createTransaction({
    required CartSummary cart,
    required String paymentMethod,
    required double paidAmount,
    String? customerId,
    String? notes,
  }) =>
      _remote.createTransaction(
        items: cart.items
            .map((i) => {
                  'productId': i.productId,
                  'qty': i.qty,
                  'discount': i.discount,
                })
            .toList(),
        paymentMethod: paymentMethod,
        paidAmount: paidAmount,
        customerId: customerId,
        discountAmount: cart.discountAmount,
        taxPercent: cart.taxPercent,
        notes: notes,
      );
}
