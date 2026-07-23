import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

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
class ProductModel with _$ProductModel {
  const factory ProductModel({
    required String id,
    required String sku,
    required String name,
    String? description,
    String? barcode,
    @_DoubleConverter() required double price,
    @_DoubleConverter() @Default(0.0) double costPrice,
    @_IntConverter() @Default(0) int stock,
    @_IntConverter() @Default(5) int minStock,
    @Default('pcs') String unit,
    @Default(true) bool isActive,
    required String categoryId,
    CategoryModel? category,
    String? createdAt,
    String? updatedAt,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);
}

@freezed
class CategoryModel with _$CategoryModel {
  const factory CategoryModel({
    required String id,
    required String name,
    @Default('#6366F1') String color,
    String? icon,
    @Default(0) int productCount,
  }) = _CategoryModel;

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);
}

@freezed
class ProductListResponse with _$ProductListResponse {
  const factory ProductListResponse({
    required List<ProductModel> data,
    required ProductMeta meta,
  }) = _ProductListResponse;

  factory ProductListResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductListResponseFromJson(json);
}

@freezed
class ProductMeta with _$ProductMeta {
  const factory ProductMeta({
    required int total,
    required int page,
    required int limit,
    required int totalPages,
  }) = _ProductMeta;

  factory ProductMeta.fromJson(Map<String, dynamic> json) =>
      _$ProductMetaFromJson(json);
}
