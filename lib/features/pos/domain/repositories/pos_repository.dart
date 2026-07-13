import 'package:pos_flutter/features/pos/data/models/cart_item_model.dart';
import 'package:pos_flutter/features/pos/data/models/product_pos_model.dart';
import 'package:pos_flutter/features/pos/domain/entities/cart_entity.dart';

abstract interface class PosRepository {
  Future<PaginatedProductsModel> getProducts({
    String? query,
    String? categoryId,
    int page = 1,
    int limit = 50,
  });

  Future<ProductPosModel> getProductByBarcode(String barcode);

  Future<TransactionResponseModel> createTransaction({
    required CartSummary cart,
    required String paymentMethod,
    required double paidAmount,
    String? customerId,
    String? notes,
  });
}
