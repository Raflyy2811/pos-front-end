import 'package:freezed_annotation/freezed_annotation.dart';

part 'inventory_model.freezed.dart';
part 'inventory_model.g.dart';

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

// ── Stock Summary ──────────────────────────────────────────────────────────

@freezed
class StockSummaryModel with _$StockSummaryModel {
  const factory StockSummaryModel({
    required int totalProducts,
    required int lowStockCount,
    required int outOfStockCount,
    required List<LowStockProductModel> lowStockProducts,
  }) = _StockSummaryModel;

  factory StockSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$StockSummaryModelFromJson(json);
}

@freezed
class LowStockProductModel with _$LowStockProductModel {
  const factory LowStockProductModel({
    required String id,
    required String sku,
    required String name,
    required int stock,
    required int minStock,
    required String unit,
    CategoryInfoModel? category,
  }) = _LowStockProductModel;

  factory LowStockProductModel.fromJson(Map<String, dynamic> json) =>
      _$LowStockProductModelFromJson(json);
}

@freezed
class CategoryInfoModel with _$CategoryInfoModel {
  const factory CategoryInfoModel({
    required String id,
    required String name,
    String? color,
    String? icon,
  }) = _CategoryInfoModel;

  factory CategoryInfoModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryInfoModelFromJson(json);
}

// ── Stock Mutation ─────────────────────────────────────────────────────────

@freezed
class StockMutationModel with _$StockMutationModel {
  const factory StockMutationModel({
    required String id,
    required String type,
    required int qty,
    required int qtyBefore,
    required int qtyAfter,
    String? notes,
    required String createdAt,
    required String productId,
    ProductInfoModel? product,
    BranchInfoModel? branch,
  }) = _StockMutationModel;

  factory StockMutationModel.fromJson(Map<String, dynamic> json) =>
      _$StockMutationModelFromJson(json);
}

@freezed
class ProductInfoModel with _$ProductInfoModel {
  const factory ProductInfoModel({
    required String id,
    required String sku,
    required String name,
    @Default('pcs') String unit,
  }) = _ProductInfoModel;

  factory ProductInfoModel.fromJson(Map<String, dynamic> json) =>
      _$ProductInfoModelFromJson(json);
}

@freezed
class BranchInfoModel with _$BranchInfoModel {
  const factory BranchInfoModel({
    required String id,
    required String name,
  }) = _BranchInfoModel;

  factory BranchInfoModel.fromJson(Map<String, dynamic> json) =>
      _$BranchInfoModelFromJson(json);
}

@freezed
class MutationListResponse with _$MutationListResponse {
  const factory MutationListResponse({
    required List<StockMutationModel> data,
    required MutationMeta meta,
  }) = _MutationListResponse;

  factory MutationListResponse.fromJson(Map<String, dynamic> json) =>
      _$MutationListResponseFromJson(json);
}

@freezed
class MutationMeta with _$MutationMeta {
  const factory MutationMeta({
    required int total,
    required int page,
    required int limit,
    required int totalPages,
  }) = _MutationMeta;

  factory MutationMeta.fromJson(Map<String, dynamic> json) =>
      _$MutationMetaFromJson(json);
}

// ── Adjust Stock Request ───────────────────────────────────────────────────

@freezed
class AdjustStockResultModel with _$AdjustStockResultModel {
  const factory AdjustStockResultModel({
    required AdjustedProductModel product,
    required StockMutationModel mutation,
  }) = _AdjustStockResultModel;

  factory AdjustStockResultModel.fromJson(Map<String, dynamic> json) =>
      _$AdjustStockResultModelFromJson(json);
}

@freezed
class AdjustedProductModel with _$AdjustedProductModel {
  const factory AdjustedProductModel({
    required String id,
    required String name,
    required String sku,
    required int stock,
    required int minStock,
    required String unit,
  }) = _AdjustedProductModel;

  factory AdjustedProductModel.fromJson(Map<String, dynamic> json) =>
      _$AdjustedProductModelFromJson(json);
}
