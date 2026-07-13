import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/features/pos/data/models/product_pos_model.dart';
import 'package:pos_flutter/features/pos/domain/entities/cart_entity.dart';

class CartNotifier extends Notifier<CartSummary> {
  @override
  CartSummary build() => const CartSummary(items: []);

  // Tambah produk ke keranjang
  void addProduct(ProductPosModel product) {
    final items = [...state.items];
    final existingIndex = items.indexWhere((i) => i.productId == product.id);

    if (existingIndex >= 0) {
      final existing = items[existingIndex];
      if (existing.qty >= product.stock) return; // Stok habis
      items[existingIndex] = existing.copyWith(qty: existing.qty + 1);
    } else {
      if (product.stock <= 0) return;
      items.add(CartItem(
        productId: product.id,
        productName: product.name,
        productSku: product.sku,
        unitPrice: product.price,
        qty: 1,
        maxStock: product.stock,
      ));
    }

    state = CartSummary(
      items: items,
      discountAmount: state.discountAmount,
      taxPercent: state.taxPercent,
    );
  }

  // Ubah qty item
  void updateQty(String productId, int qty) {
    if (qty <= 0) {
      removeItem(productId);
      return;
    }

    final items = state.items.map((item) {
      if (item.productId == productId) {
        final newQty = qty.clamp(1, item.maxStock);
        return item.copyWith(qty: newQty);
      }
      return item;
    }).toList();

    state = CartSummary(
      items: items,
      discountAmount: state.discountAmount,
      taxPercent: state.taxPercent,
    );
  }

  // Hapus item
  void removeItem(String productId) {
    final items = state.items.where((i) => i.productId != productId).toList();
    state = CartSummary(
      items: items,
      discountAmount: state.discountAmount,
      taxPercent: state.taxPercent,
    );
  }

  // Set diskon total
  void setDiscount(double amount) {
    state = CartSummary(
      items: state.items,
      discountAmount: amount,
      taxPercent: state.taxPercent,
    );
  }

  // Kosongkan keranjang
  void clearCart() {
    state = const CartSummary(items: []);
  }
}

final cartProvider = NotifierProvider<CartNotifier, CartSummary>(
  CartNotifier.new,
);
