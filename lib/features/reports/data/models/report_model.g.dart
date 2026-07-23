// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PaymentBreakdownModelImpl _$$PaymentBreakdownModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PaymentBreakdownModelImpl(
      method: json['method'] as String? ?? '',
      total: json['total'] == null
          ? 0
          : const _DoubleConverter().fromJson(json['total']),
      count: json['count'] == null
          ? 0
          : const _IntConverter().fromJson(json['count']),
    );

Map<String, dynamic> _$$PaymentBreakdownModelImplToJson(
        _$PaymentBreakdownModelImpl instance) =>
    <String, dynamic>{
      'method': instance.method,
      'total': const _DoubleConverter().toJson(instance.total),
      'count': const _IntConverter().toJson(instance.count),
    };

_$ProductCategoryModelImpl _$$ProductCategoryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductCategoryModelImpl(
      id: json['id'] as String?,
      name: json['name'] as String?,
      color: json['color'] as String?,
    );

Map<String, dynamic> _$$ProductCategoryModelImplToJson(
        _$ProductCategoryModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'color': instance.color,
    };

_$BestSellingProductModelImpl _$$BestSellingProductModelImplFromJson(
        Map<String, dynamic> json) =>
    _$BestSellingProductModelImpl(
      rank: json['rank'] == null
          ? 0
          : const _IntConverter().fromJson(json['rank']),
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      productSku: json['productSku'] as String?,
      category: json['category'] == null
          ? null
          : ProductCategoryModel.fromJson(
              json['category'] as Map<String, dynamic>),
      currentStock: json['currentStock'] == null
          ? 0
          : const _IntConverter().fromJson(json['currentStock']),
      totalQtySold: json['totalQtySold'] == null
          ? 0
          : const _IntConverter().fromJson(json['totalQtySold']),
      totalRevenue: json['totalRevenue'] == null
          ? 0
          : const _DoubleConverter().fromJson(json['totalRevenue']),
      totalTransactions: json['totalTransactions'] == null
          ? 0
          : const _IntConverter().fromJson(json['totalTransactions']),
    );

Map<String, dynamic> _$$BestSellingProductModelImplToJson(
        _$BestSellingProductModelImpl instance) =>
    <String, dynamic>{
      'rank': const _IntConverter().toJson(instance.rank),
      'productId': instance.productId,
      'productName': instance.productName,
      'productSku': instance.productSku,
      'category': instance.category,
      'currentStock': const _IntConverter().toJson(instance.currentStock),
      'totalQtySold': const _IntConverter().toJson(instance.totalQtySold),
      'totalRevenue': const _DoubleConverter().toJson(instance.totalRevenue),
      'totalTransactions':
          const _IntConverter().toJson(instance.totalTransactions),
    };

_$TopProductModelImpl _$$TopProductModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TopProductModelImpl(
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      productSku: json['productSku'] as String?,
      totalQty: json['totalQty'] == null
          ? 0
          : const _IntConverter().fromJson(json['totalQty']),
      totalRevenue: json['totalRevenue'] == null
          ? 0
          : const _DoubleConverter().fromJson(json['totalRevenue']),
    );

Map<String, dynamic> _$$TopProductModelImplToJson(
        _$TopProductModelImpl instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'productName': instance.productName,
      'productSku': instance.productSku,
      'totalQty': const _IntConverter().toJson(instance.totalQty),
      'totalRevenue': const _DoubleConverter().toJson(instance.totalRevenue),
    };

_$DailyReportSummaryModelImpl _$$DailyReportSummaryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DailyReportSummaryModelImpl(
      totalTransactions: json['totalTransactions'] == null
          ? 0
          : const _IntConverter().fromJson(json['totalTransactions']),
      totalRevenue: json['totalRevenue'] == null
          ? 0
          : const _DoubleConverter().fromJson(json['totalRevenue']),
      totalDiscount: json['totalDiscount'] == null
          ? 0
          : const _DoubleConverter().fromJson(json['totalDiscount']),
      totalTax: json['totalTax'] == null
          ? 0
          : const _DoubleConverter().fromJson(json['totalTax']),
      averageTransaction: json['averageTransaction'] == null
          ? 0
          : const _DoubleConverter().fromJson(json['averageTransaction']),
      maxTransaction: json['maxTransaction'] == null
          ? 0
          : const _DoubleConverter().fromJson(json['maxTransaction']),
      minTransaction: json['minTransaction'] == null
          ? 0
          : const _DoubleConverter().fromJson(json['minTransaction']),
    );

Map<String, dynamic> _$$DailyReportSummaryModelImplToJson(
        _$DailyReportSummaryModelImpl instance) =>
    <String, dynamic>{
      'totalTransactions':
          const _IntConverter().toJson(instance.totalTransactions),
      'totalRevenue': const _DoubleConverter().toJson(instance.totalRevenue),
      'totalDiscount': const _DoubleConverter().toJson(instance.totalDiscount),
      'totalTax': const _DoubleConverter().toJson(instance.totalTax),
      'averageTransaction':
          const _DoubleConverter().toJson(instance.averageTransaction),
      'maxTransaction':
          const _DoubleConverter().toJson(instance.maxTransaction),
      'minTransaction':
          const _DoubleConverter().toJson(instance.minTransaction),
    };

_$DailyReportModelImpl _$$DailyReportModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DailyReportModelImpl(
      date: DateTime.parse(json['date'] as String),
      summary: json['summary'] == null
          ? const DailyReportSummaryModel()
          : DailyReportSummaryModel.fromJson(
              json['summary'] as Map<String, dynamic>),
      paymentBreakdown: (json['paymentBreakdown'] as List<dynamic>?)
              ?.map((e) =>
                  PaymentBreakdownModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      topProducts: (json['topProducts'] as List<dynamic>?)
              ?.map((e) => TopProductModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$DailyReportModelImplToJson(
        _$DailyReportModelImpl instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'summary': instance.summary,
      'paymentBreakdown': instance.paymentBreakdown,
      'topProducts': instance.topProducts,
    };

_$MonthlyReportSummaryModelImpl _$$MonthlyReportSummaryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$MonthlyReportSummaryModelImpl(
      totalTransactions: json['totalTransactions'] == null
          ? 0
          : const _IntConverter().fromJson(json['totalTransactions']),
      totalRevenue: json['totalRevenue'] == null
          ? 0
          : const _DoubleConverter().fromJson(json['totalRevenue']),
      totalDiscount: json['totalDiscount'] == null
          ? 0
          : const _DoubleConverter().fromJson(json['totalDiscount']),
      averageTransaction: json['averageTransaction'] == null
          ? 0
          : const _DoubleConverter().fromJson(json['averageTransaction']),
    );

Map<String, dynamic> _$$MonthlyReportSummaryModelImplToJson(
        _$MonthlyReportSummaryModelImpl instance) =>
    <String, dynamic>{
      'totalTransactions':
          const _IntConverter().toJson(instance.totalTransactions),
      'totalRevenue': const _DoubleConverter().toJson(instance.totalRevenue),
      'totalDiscount': const _DoubleConverter().toJson(instance.totalDiscount),
      'averageTransaction':
          const _DoubleConverter().toJson(instance.averageTransaction),
    };

_$MonthlyReportModelImpl _$$MonthlyReportModelImplFromJson(
        Map<String, dynamic> json) =>
    _$MonthlyReportModelImpl(
      year: json['year'] == null
          ? 0
          : const _IntConverter().fromJson(json['year']),
      month: json['month'] == null
          ? 0
          : const _IntConverter().fromJson(json['month']),
      summary: json['summary'] == null
          ? const MonthlyReportSummaryModel()
          : MonthlyReportSummaryModel.fromJson(
              json['summary'] as Map<String, dynamic>),
      paymentBreakdown: (json['paymentBreakdown'] as List<dynamic>?)
              ?.map((e) =>
                  PaymentBreakdownModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      topProducts: (json['topProducts'] as List<dynamic>?)
              ?.map((e) => TopProductModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$MonthlyReportModelImplToJson(
        _$MonthlyReportModelImpl instance) =>
    <String, dynamic>{
      'year': const _IntConverter().toJson(instance.year),
      'month': const _IntConverter().toJson(instance.month),
      'summary': instance.summary,
      'paymentBreakdown': instance.paymentBreakdown,
      'topProducts': instance.topProducts,
    };

_$CashierInfoModelImpl _$$CashierInfoModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CashierInfoModelImpl(
      id: json['id'] as String?,
      name: json['name'] as String? ?? 'Tidak diketahui',
      username: json['username'] as String?,
    );

Map<String, dynamic> _$$CashierInfoModelImplToJson(
        _$CashierInfoModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'username': instance.username,
    };

_$CashierPerformanceModelImpl _$$CashierPerformanceModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CashierPerformanceModelImpl(
      cashier: json['cashier'] == null
          ? null
          : CashierInfoModel.fromJson(json['cashier'] as Map<String, dynamic>),
      totalTransactions: json['totalTransactions'] == null
          ? 0
          : const _IntConverter().fromJson(json['totalTransactions']),
      totalRevenue: json['totalRevenue'] == null
          ? 0
          : const _DoubleConverter().fromJson(json['totalRevenue']),
      averageTransaction: json['averageTransaction'] == null
          ? 0
          : const _DoubleConverter().fromJson(json['averageTransaction']),
    );

Map<String, dynamic> _$$CashierPerformanceModelImplToJson(
        _$CashierPerformanceModelImpl instance) =>
    <String, dynamic>{
      'cashier': instance.cashier,
      'totalTransactions':
          const _IntConverter().toJson(instance.totalTransactions),
      'totalRevenue': const _DoubleConverter().toJson(instance.totalRevenue),
      'averageTransaction':
          const _DoubleConverter().toJson(instance.averageTransaction),
    };
