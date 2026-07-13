import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_pos_model.freezed.dart';
part 'product_pos_model.g.dart';

// Helper converter untuk handle String/num dari backend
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
class ProductPosModel with _$ProductPosModel {
  const factory ProductPosModel({
    required String id,
    required String sku,
    required String name,
    String? barcode,
    @_DoubleConverter() required double price,
    @_DoubleConverter() @Default(0.0) double costPrice,
    @_IntConverter() required int stock,
    @_IntConverter() @Default(5) int minStock,
    @Default('pcs') String unit,
    @Default(true) bool isActive,
    CategoryPosModel? category,
  }) = _ProductPosModel;

  factory ProductPosModel.fromJson(Map<String, dynamic> json) =>
      _$ProductPosModelFromJson(json);
}

@freezed
class CategoryPosModel with _$CategoryPosModel {
  const factory CategoryPosModel({
    required String id,
    required String name,
    String? color,
    String? icon,
  }) = _CategoryPosModel;

  factory CategoryPosModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryPosModelFromJson(json);
}

@freezed
class PaginatedProductsModel with _$PaginatedProductsModel {
  const factory PaginatedProductsModel({
    required List<ProductPosModel> data,
    required MetaModel meta,
  }) = _PaginatedProductsModel;

  factory PaginatedProductsModel.fromJson(Map<String, dynamic> json) =>
      _$PaginatedProductsModelFromJson(json);
}

@freezed
class MetaModel with _$MetaModel {
  const factory MetaModel({
    required int total,
    required int page,
    required int limit,
    required int totalPages,
  }) = _MetaModel;

  factory MetaModel.fromJson(Map<String, dynamic> json) =>
      _$MetaModelFromJson(json);
}
