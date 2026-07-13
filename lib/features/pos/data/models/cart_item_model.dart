import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_item_model.freezed.dart';
part 'cart_item_model.g.dart';

class _DoubleConverter implements JsonConverter<double, dynamic> {
  const _DoubleConverter();

  @override
  double fromJson(dynamic value) {
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  @override
  dynamic toJson(double value) => value;
}

@freezed
class TransactionResponseModel with _$TransactionResponseModel {
  const factory TransactionResponseModel({
    required String id,
    required String invoiceNo,
    @_DoubleConverter() required double subtotal,
    @_DoubleConverter() @Default(0.0) double discountAmount,
    @_DoubleConverter() @Default(0.0) double taxAmount,
    @_DoubleConverter() required double totalAmount,
    @_DoubleConverter() required double paidAmount,
    @_DoubleConverter() @Default(0.0) double changeAmount,
    required String paymentMethod,
    required String status,
    String? notes,
    required String createdAt,
    @Default([]) List<TransactionItemResponseModel> items,
    CashierModel? cashier,
  }) = _TransactionResponseModel;

  factory TransactionResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionResponseModelFromJson(json);
}

@freezed
class TransactionItemResponseModel with _$TransactionItemResponseModel {
  const factory TransactionItemResponseModel({
    required String id,
    required String productName,
    required String productSku,
    required int qty,
    @_DoubleConverter() required double unitPrice,
    @_DoubleConverter() @Default(0.0) double discount,
    @_DoubleConverter() required double subtotal,
  }) = _TransactionItemResponseModel;

  factory TransactionItemResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionItemResponseModelFromJson(json);
}

@freezed
class CashierModel with _$CashierModel {
  const factory CashierModel({
    required String id,
    required String name,
    required String username,
  }) = _CashierModel;

  factory CashierModel.fromJson(Map<String, dynamic> json) =>
      _$CashierModelFromJson(json);
}
