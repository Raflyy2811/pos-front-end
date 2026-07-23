// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LowStockItemModelImpl _$$LowStockItemModelImplFromJson(
        Map<String, dynamic> json) =>
    _$LowStockItemModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      stock: const _IntConverter().fromJson(json['stock']),
      minStock: const _IntConverter().fromJson(json['minStock']),
    );

Map<String, dynamic> _$$LowStockItemModelImplToJson(
        _$LowStockItemModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'stock': const _IntConverter().toJson(instance.stock),
      'minStock': const _IntConverter().toJson(instance.minStock),
    };

_$RecentTransactionModelImpl _$$RecentTransactionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RecentTransactionModelImpl(
      id: json['id'] as String,
      invoiceNumber: json['invoiceNumber'] as String,
      total: const _DoubleConverter().fromJson(json['total']),
      cashierName: json['cashierName'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$RecentTransactionModelImplToJson(
        _$RecentTransactionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'invoiceNumber': instance.invoiceNumber,
      'total': const _DoubleConverter().toJson(instance.total),
      'cashierName': instance.cashierName,
      'createdAt': instance.createdAt.toIso8601String(),
    };

_$DashboardSummaryModelImpl _$$DashboardSummaryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DashboardSummaryModelImpl(
      todaySales: json['todaySales'] == null
          ? 0
          : const _DoubleConverter().fromJson(json['todaySales']),
      todayTransactions: json['todayTransactions'] == null
          ? 0
          : const _IntConverter().fromJson(json['todayTransactions']),
      monthSales: json['monthSales'] == null
          ? 0
          : const _DoubleConverter().fromJson(json['monthSales']),
      monthTransactions: json['monthTransactions'] == null
          ? 0
          : const _IntConverter().fromJson(json['monthTransactions']),
      lowStockProducts: (json['lowStockProducts'] as List<dynamic>?)
              ?.map(
                  (e) => LowStockItemModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      recentTransactions: (json['recentTransactions'] as List<dynamic>?)
              ?.map((e) =>
                  RecentTransactionModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$DashboardSummaryModelImplToJson(
        _$DashboardSummaryModelImpl instance) =>
    <String, dynamic>{
      'todaySales': const _DoubleConverter().toJson(instance.todaySales),
      'todayTransactions':
          const _IntConverter().toJson(instance.todayTransactions),
      'monthSales': const _DoubleConverter().toJson(instance.monthSales),
      'monthTransactions':
          const _IntConverter().toJson(instance.monthTransactions),
      'lowStockProducts': instance.lowStockProducts,
      'recentTransactions': instance.recentTransactions,
    };
