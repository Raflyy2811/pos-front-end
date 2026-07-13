class CartItem {
  final String productId;
  final String productName;
  final String productSku;
  final double unitPrice;
  final int qty;
  final double discount;
  final int maxStock;

  const CartItem({
    required this.productId,
    required this.productName,
    required this.productSku,
    required this.unitPrice,
    required this.qty,
    required this.maxStock,
    this.discount = 0,
  });

  double get subtotal => (unitPrice * qty) - discount;

  CartItem copyWith({
    int? qty,
    double? discount,
  }) {
    return CartItem(
      productId: productId,
      productName: productName,
      productSku: productSku,
      unitPrice: unitPrice,
      qty: qty ?? this.qty,
      discount: discount ?? this.discount,
      maxStock: maxStock,
    );
  }
}

class CartSummary {
  final List<CartItem> items;
  final double discountAmount;
  final double taxPercent;

  const CartSummary({
    required this.items,
    this.discountAmount = 0,
    this.taxPercent = 0,
  });

  double get subtotal => items.fold(0, (sum, item) => sum + item.subtotal);

  double get taxAmount => (subtotal * taxPercent) / 100;

  double get totalAmount =>
      (subtotal - discountAmount + taxAmount).clamp(0, double.infinity);

  int get totalItems => items.fold(0, (sum, item) => sum + item.qty);

  bool get isEmpty => items.isEmpty;
}
