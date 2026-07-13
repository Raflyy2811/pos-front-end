// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TransactionResponseModelImpl _$$TransactionResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TransactionResponseModelImpl(
      id: json['id'] as String,
      invoiceNo: json['invoiceNo'] as String,
      subtotal: const _DoubleConverter().fromJson(json['subtotal']),
      discountAmount: json['discountAmount'] == null
          ? 0.0
          : const _DoubleConverter().fromJson(json['discountAmount']),
      taxAmount: json['taxAmount'] == null
          ? 0.0
          : const _DoubleConverter().fromJson(json['taxAmount']),
      totalAmount: const _DoubleConverter().fromJson(json['totalAmount']),
      paidAmount: const _DoubleConverter().fromJson(json['paidAmount']),
      changeAmount: json['changeAmount'] == null
          ? 0.0
          : const _DoubleConverter().fromJson(json['changeAmount']),
      paymentMethod: json['paymentMethod'] as String,
      status: json['status'] as String,
      notes: json['notes'] as String?,
      createdAt: json['createdAt'] as String,
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => TransactionItemResponseModel.fromJson(
                  e as Map<String, dynamic>))
              .toList() ??
          const [],
      cashier: json['cashier'] == null
          ? null
          : CashierModel.fromJson(json['cashier'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$TransactionResponseModelImplToJson(
        _$TransactionResponseModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'invoiceNo': instance.invoiceNo,
      'subtotal': const _DoubleConverter().toJson(instance.subtotal),
      'discountAmount':
          const _DoubleConverter().toJson(instance.discountAmount),
      'taxAmount': const _DoubleConverter().toJson(instance.taxAmount),
      'totalAmount': const _DoubleConverter().toJson(instance.totalAmount),
      'paidAmount': const _DoubleConverter().toJson(instance.paidAmount),
      'changeAmount': const _DoubleConverter().toJson(instance.changeAmount),
      'paymentMethod': instance.paymentMethod,
      'status': instance.status,
      'notes': instance.notes,
      'createdAt': instance.createdAt,
      'items': instance.items,
      'cashier': instance.cashier,
    };

_$TransactionItemResponseModelImpl _$$TransactionItemResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TransactionItemResponseModelImpl(
      id: json['id'] as String,
      productName: json['productName'] as String,
      productSku: json['productSku'] as String,
      qty: (json['qty'] as num).toInt(),
      unitPrice: const _DoubleConverter().fromJson(json['unitPrice']),
      discount: json['discount'] == null
          ? 0.0
          : const _DoubleConverter().fromJson(json['discount']),
      subtotal: const _DoubleConverter().fromJson(json['subtotal']),
    );

Map<String, dynamic> _$$TransactionItemResponseModelImplToJson(
        _$TransactionItemResponseModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productName': instance.productName,
      'productSku': instance.productSku,
      'qty': instance.qty,
      'unitPrice': const _DoubleConverter().toJson(instance.unitPrice),
      'discount': const _DoubleConverter().toJson(instance.discount),
      'subtotal': const _DoubleConverter().toJson(instance.subtotal),
    };

_$CashierModelImpl _$$CashierModelImplFromJson(Map<String, dynamic> json) =>
    _$CashierModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      username: json['username'] as String,
    );

Map<String, dynamic> _$$CashierModelImplToJson(_$CashierModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'username': instance.username,
    };
