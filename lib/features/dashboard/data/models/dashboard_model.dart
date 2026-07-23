import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/dashboard_entity.dart';

part 'dashboard_model.freezed.dart';
part 'dashboard_model.g.dart';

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

@freezed
class LowStockItemModel with _$LowStockItemModel {
  const factory LowStockItemModel({
    required String id,
    required String name,
    @_IntConverter() required int stock,
    @_IntConverter() required int minStock,
  }) = _LowStockItemModel;

  factory LowStockItemModel.fromJson(Map<String, dynamic> json) =>
      _$LowStockItemModelFromJson(json);
}

extension LowStockItemModelX on LowStockItemModel {
  LowStockItemEntity toEntity() => LowStockItemEntity(
        id: id,
        name: name,
        stock: stock,
        minStock: minStock,
      );
}

@freezed
class RecentTransactionModel with _$RecentTransactionModel {
  const factory RecentTransactionModel({
    required String id,
    required String invoiceNumber,
    @_DoubleConverter() required double total,
    required String cashierName,
    required DateTime createdAt,
  }) = _RecentTransactionModel;

  factory RecentTransactionModel.fromJson(Map<String, dynamic> json) =>
      _$RecentTransactionModelFromJson(json);
}

extension RecentTransactionModelX on RecentTransactionModel {
  RecentTransactionEntity toEntity() => RecentTransactionEntity(
        id: id,
        invoiceNumber: invoiceNumber,
        total: total,
        cashierName: cashierName,
        createdAt: createdAt,
      );
}

@freezed
class DashboardSummaryModel with _$DashboardSummaryModel {
  const factory DashboardSummaryModel({
    @_DoubleConverter() @Default(0) double todaySales,
    @_IntConverter() @Default(0) int todayTransactions,
    @_DoubleConverter() @Default(0) double monthSales,
    @_IntConverter() @Default(0) int monthTransactions,
    @Default([]) List<LowStockItemModel> lowStockProducts,
    @Default([]) List<RecentTransactionModel> recentTransactions,
  }) = _DashboardSummaryModel;

  factory DashboardSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardSummaryModelFromJson(json);
}

extension DashboardSummaryModelX on DashboardSummaryModel {
  DashboardSummaryEntity toEntity() => DashboardSummaryEntity(
        todaySales: todaySales,
        todayTransactions: todayTransactions,
        monthSales: monthSales,
        monthTransactions: monthTransactions,
        lowStockProducts: lowStockProducts.map((e) => e.toEntity()).toList(),
        recentTransactions:
            recentTransactions.map((e) => e.toEntity()).toList(),
      );
}
