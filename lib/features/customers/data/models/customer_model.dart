import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_model.freezed.dart';
part 'customer_model.g.dart';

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
class CustomerModel with _$CustomerModel {
  const factory CustomerModel({
    required String id,
    required String name,
    String? phone,
    String? email,
    String? address,
    @Default(0) int points,
    @_DoubleConverter() @Default(0.0) double totalSpent,
    @Default(true) bool isActive,
    String? createdAt,
    int? transactionCount,
  }) = _CustomerModel;

  factory CustomerModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerModelFromJson(json);
}

@freezed
class CustomerListResponse with _$CustomerListResponse {
  const factory CustomerListResponse({
    required List<CustomerModel> data,
    required CustomerMeta meta,
  }) = _CustomerListResponse;

  factory CustomerListResponse.fromJson(Map<String, dynamic> json) =>
      _$CustomerListResponseFromJson(json);
}

@freezed
class CustomerMeta with _$CustomerMeta {
  const factory CustomerMeta({
    required int total,
    required int page,
    required int limit,
    required int totalPages,
  }) = _CustomerMeta;

  factory CustomerMeta.fromJson(Map<String, dynamic> json) =>
      _$CustomerMetaFromJson(json);
}

// Transaction history model
@freezed
class CustomerTransactionModel with _$CustomerTransactionModel {
  const factory CustomerTransactionModel({
    required String id,
    required String invoiceNo,
    @_DoubleConverter() required double totalAmount,
    required String paymentMethod,
    required String status,
    required String createdAt,
    int? itemCount,
    CashierInfoModel? cashier,
  }) = _CustomerTransactionModel;

  factory CustomerTransactionModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerTransactionModelFromJson(json);
}

@freezed
class CashierInfoModel with _$CashierInfoModel {
  const factory CashierInfoModel({
    required String id,
    required String name,
  }) = _CashierInfoModel;

  factory CashierInfoModel.fromJson(Map<String, dynamic> json) =>
      _$CashierInfoModelFromJson(json);
}
