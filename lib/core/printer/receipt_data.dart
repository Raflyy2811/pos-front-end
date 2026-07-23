class ReceiptItem {
  final String name;
  final int qty;
  final double price;
  final double subtotal;

  const ReceiptItem({
    required this.name,
    required this.qty,
    required this.price,
    required this.subtotal,
  });
}

class ReceiptData {
  final String storeName;
  final String invoiceNo;
  final DateTime dateTime;
  final String cashierName;
  final List<ReceiptItem> items;
  final double subtotal;
  final double discount;
  final double tax;
  final double total;
  final String paymentMethod;
  final double? cashReceived;
  final double? change;

  const ReceiptData({
    required this.storeName,
    required this.invoiceNo,
    required this.dateTime,
    required this.cashierName,
    required this.items,
    required this.subtotal,
    this.discount = 0,
    this.tax = 0,
    required this.total,
    required this.paymentMethod,
    this.cashReceived,
    this.change,
  });
}
