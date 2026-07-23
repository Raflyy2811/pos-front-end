import '../../../../core/printer/receipt_data.dart';
import '../../data/models/cart_item_model.dart';

extension TransactionReceiptMapper on TransactionResponseModel {
  ReceiptData toReceiptData({required String storeName}) {
    return ReceiptData(
      storeName: storeName,
      invoiceNo: invoiceNo,
      dateTime: DateTime.tryParse(createdAt) ?? DateTime.now(),
      cashierName: cashier?.name ?? 'Kasir',
      items: items
          .map((e) => ReceiptItem(
                name: e.productName,
                qty: e.qty,
                price: e.unitPrice,
                subtotal: e.subtotal,
              ))
          .toList(),
      subtotal: subtotal,
      discount: discountAmount,
      tax: taxAmount,
      total: totalAmount,
      paymentMethod: paymentMethod,
      cashReceived: paidAmount,
      change: changeAmount,
    );
  }
}
