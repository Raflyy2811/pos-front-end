// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CustomerModelImpl _$$CustomerModelImplFromJson(Map<String, dynamic> json) =>
    _$CustomerModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      address: json['address'] as String?,
      points: (json['points'] as num?)?.toInt() ?? 0,
      totalSpent: json['totalSpent'] == null
          ? 0.0
          : const _DoubleConverter().fromJson(json['totalSpent']),
      isActive: json['isActive'] as bool? ?? true,
      createdAt: json['createdAt'] as String?,
      transactionCount: (json['transactionCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$CustomerModelImplToJson(_$CustomerModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'phone': instance.phone,
      'email': instance.email,
      'address': instance.address,
      'points': instance.points,
      'totalSpent': const _DoubleConverter().toJson(instance.totalSpent),
      'isActive': instance.isActive,
      'createdAt': instance.createdAt,
      'transactionCount': instance.transactionCount,
    };

_$CustomerListResponseImpl _$$CustomerListResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$CustomerListResponseImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => CustomerModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: CustomerMeta.fromJson(json['meta'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$CustomerListResponseImplToJson(
        _$CustomerListResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'meta': instance.meta,
    };

_$CustomerMetaImpl _$$CustomerMetaImplFromJson(Map<String, dynamic> json) =>
    _$CustomerMetaImpl(
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
    );

Map<String, dynamic> _$$CustomerMetaImplToJson(_$CustomerMetaImpl instance) =>
    <String, dynamic>{
      'total': instance.total,
      'page': instance.page,
      'limit': instance.limit,
      'totalPages': instance.totalPages,
    };

_$CustomerTransactionModelImpl _$$CustomerTransactionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CustomerTransactionModelImpl(
      id: json['id'] as String,
      invoiceNo: json['invoiceNo'] as String,
      totalAmount: const _DoubleConverter().fromJson(json['totalAmount']),
      paymentMethod: json['paymentMethod'] as String,
      status: json['status'] as String,
      createdAt: json['createdAt'] as String,
      itemCount: (json['itemCount'] as num?)?.toInt(),
      cashier: json['cashier'] == null
          ? null
          : CashierInfoModel.fromJson(json['cashier'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$CustomerTransactionModelImplToJson(
        _$CustomerTransactionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'invoiceNo': instance.invoiceNo,
      'totalAmount': const _DoubleConverter().toJson(instance.totalAmount),
      'paymentMethod': instance.paymentMethod,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'itemCount': instance.itemCount,
      'cashier': instance.cashier,
    };

_$CashierInfoModelImpl _$$CashierInfoModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CashierInfoModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$$CashierInfoModelImplToJson(
        _$CashierInfoModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
