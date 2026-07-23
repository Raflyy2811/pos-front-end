import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/report_entity.dart';

part 'report_model.freezed.dart';
part 'report_model.g.dart';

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

class _IntConverter implements JsonConverter<int, dynamic> {
  const _IntConverter();
  @override
  int fromJson(dynamic value) {
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  @override
  dynamic toJson(int value) => value;
}

// ── Payment breakdown (dipakai di /daily & /monthly) ──
@freezed
class PaymentBreakdownModel with _$PaymentBreakdownModel {
  const factory PaymentBreakdownModel({
    @Default('') String method,
    @_DoubleConverter() @Default(0) double total,
    @_IntConverter() @Default(0) int count,
  }) = _PaymentBreakdownModel;

  factory PaymentBreakdownModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentBreakdownModelFromJson(json);
}

extension PaymentBreakdownModelX on PaymentBreakdownModel {
  PaymentBreakdownEntity toEntity() =>
      PaymentBreakdownEntity(method: method, total: total, count: count);
}

// ── nested "category" di /best-selling ──
@freezed
class ProductCategoryModel with _$ProductCategoryModel {
  const factory ProductCategoryModel({
    String? id,
    String? name,
    String? color,
  }) = _ProductCategoryModel;

  factory ProductCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$ProductCategoryModelFromJson(json);
}

// ── /reports/best-selling (endpoint terpisah, field lebih lengkap) ──
@freezed
class BestSellingProductModel with _$BestSellingProductModel {
  const factory BestSellingProductModel({
    @_IntConverter() @Default(0) int rank,
    required String productId,
    required String productName,
    String? productSku,
    ProductCategoryModel? category,
    @_IntConverter() @Default(0) int currentStock,
    @_IntConverter() @Default(0) int totalQtySold,
    @_DoubleConverter() @Default(0) double totalRevenue,
    @_IntConverter() @Default(0) int totalTransactions,
  }) = _BestSellingProductModel;

  factory BestSellingProductModel.fromJson(Map<String, dynamic> json) =>
      _$BestSellingProductModelFromJson(json);
}

extension BestSellingProductModelX on BestSellingProductModel {
  BestSellingProductEntity toEntity() => BestSellingProductEntity(
        rank: rank,
        productId: productId,
        productName: productName,
        productSku: productSku,
        categoryName: category?.name,
        currentStock: currentStock,
        quantitySold: totalQtySold,
        revenue: totalRevenue,
        transactionCount: totalTransactions,
      );
}

// ── "topProducts" di dalam /daily & /monthly — shape lebih ringkas ──
@freezed
class TopProductModel with _$TopProductModel {
  const factory TopProductModel({
    required String productId,
    required String productName,
    String? productSku,
    @_IntConverter() @Default(0) int totalQty,
    @_DoubleConverter() @Default(0) double totalRevenue,
  }) = _TopProductModel;

  factory TopProductModel.fromJson(Map<String, dynamic> json) =>
      _$TopProductModelFromJson(json);
}

extension TopProductModelX on TopProductModel {
  BestSellingProductEntity toEntity() => BestSellingProductEntity(
        rank: 0,
        productId: productId,
        productName: productName,
        productSku: productSku,
        categoryName: null,
        currentStock: 0,
        quantitySold: totalQty,
        revenue: totalRevenue,
        transactionCount: 0,
      );
}

// ── /reports/daily ──
@freezed
class DailyReportSummaryModel with _$DailyReportSummaryModel {
  const factory DailyReportSummaryModel({
    @_IntConverter() @Default(0) int totalTransactions,
    @_DoubleConverter() @Default(0) double totalRevenue,
    @_DoubleConverter() @Default(0) double totalDiscount,
    @_DoubleConverter() @Default(0) double totalTax,
    @_DoubleConverter() @Default(0) double averageTransaction,
    @_DoubleConverter() @Default(0) double maxTransaction,
    @_DoubleConverter() @Default(0) double minTransaction,
  }) = _DailyReportSummaryModel;

  factory DailyReportSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$DailyReportSummaryModelFromJson(json);
}

@freezed
class DailyReportModel with _$DailyReportModel {
  const factory DailyReportModel({
    required DateTime date,
    @Default(DailyReportSummaryModel()) DailyReportSummaryModel summary,
    @Default([]) List<PaymentBreakdownModel> paymentBreakdown,
    @Default([]) List<TopProductModel> topProducts,
  }) = _DailyReportModel;

  factory DailyReportModel.fromJson(Map<String, dynamic> json) =>
      _$DailyReportModelFromJson(json);
}

extension DailyReportModelX on DailyReportModel {
  DailyReportEntity toEntity() => DailyReportEntity(
        date: date,
        totalTransactions: summary.totalTransactions,
        totalRevenue: summary.totalRevenue,
        totalDiscount: summary.totalDiscount,
        totalTax: summary.totalTax,
        averageTransaction: summary.averageTransaction,
        maxTransaction: summary.maxTransaction,
        minTransaction: summary.minTransaction,
        paymentBreakdown: paymentBreakdown.map((e) => e.toEntity()).toList(),
        topProducts: topProducts.map((e) => e.toEntity()).toList(),
      );
}

// ── /reports/monthly ──
@freezed
class MonthlyReportSummaryModel with _$MonthlyReportSummaryModel {
  const factory MonthlyReportSummaryModel({
    @_IntConverter() @Default(0) int totalTransactions,
    @_DoubleConverter() @Default(0) double totalRevenue,
    @_DoubleConverter() @Default(0) double totalDiscount,
    @_DoubleConverter() @Default(0) double averageTransaction,
  }) = _MonthlyReportSummaryModel;

  factory MonthlyReportSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$MonthlyReportSummaryModelFromJson(json);
}

@freezed
class MonthlyReportModel with _$MonthlyReportModel {
  const factory MonthlyReportModel({
    @_IntConverter() @Default(0) int year,
    @_IntConverter() @Default(0) int month,
    @Default(MonthlyReportSummaryModel()) MonthlyReportSummaryModel summary,
    @Default([]) List<PaymentBreakdownModel> paymentBreakdown,
    @Default([]) List<TopProductModel> topProducts,
  }) = _MonthlyReportModel;

  factory MonthlyReportModel.fromJson(Map<String, dynamic> json) =>
      _$MonthlyReportModelFromJson(json);
}

extension MonthlyReportModelX on MonthlyReportModel {
  MonthlyReportEntity toEntity() => MonthlyReportEntity(
        year: year,
        month: month,
        totalTransactions: summary.totalTransactions,
        totalRevenue: summary.totalRevenue,
        totalDiscount: summary.totalDiscount,
        averageTransaction: summary.averageTransaction,
        paymentBreakdown: paymentBreakdown.map((e) => e.toEntity()).toList(),
        topProducts: topProducts.map((e) => e.toEntity()).toList(),
      );
}

// ── /reports/cashiers ──
@freezed
class CashierInfoModel with _$CashierInfoModel {
  const factory CashierInfoModel({
    String? id,
    @Default('Tidak diketahui') String name,
    String? username,
  }) = _CashierInfoModel;

  factory CashierInfoModel.fromJson(Map<String, dynamic> json) =>
      _$CashierInfoModelFromJson(json);
}

@freezed
class CashierPerformanceModel with _$CashierPerformanceModel {
  const factory CashierPerformanceModel({
    CashierInfoModel? cashier,
    @_IntConverter() @Default(0) int totalTransactions,
    @_DoubleConverter() @Default(0) double totalRevenue,
    @_DoubleConverter() @Default(0) double averageTransaction,
  }) = _CashierPerformanceModel;

  factory CashierPerformanceModel.fromJson(Map<String, dynamic> json) =>
      _$CashierPerformanceModelFromJson(json);
}

extension CashierPerformanceModelX on CashierPerformanceModel {
  CashierPerformanceEntity toEntity() => CashierPerformanceEntity(
        cashierId: cashier?.id ?? '',
        cashierName: cashier?.name ?? 'Tidak diketahui',
        cashierUsername: cashier?.username,
        totalSales: totalRevenue,
        transactionCount: totalTransactions,
        averageTransaction: averageTransaction,
      );
}
