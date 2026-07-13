// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_pos_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductPosModelImpl _$$ProductPosModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductPosModelImpl(
      id: json['id'] as String,
      sku: json['sku'] as String,
      name: json['name'] as String,
      barcode: json['barcode'] as String?,
      price: const _DoubleConverter().fromJson(json['price']),
      costPrice: json['costPrice'] == null
          ? 0.0
          : const _DoubleConverter().fromJson(json['costPrice']),
      stock: const _IntConverter().fromJson(json['stock']),
      minStock: json['minStock'] == null
          ? 5
          : const _IntConverter().fromJson(json['minStock']),
      unit: json['unit'] as String? ?? 'pcs',
      isActive: json['isActive'] as bool? ?? true,
      category: json['category'] == null
          ? null
          : CategoryPosModel.fromJson(json['category'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ProductPosModelImplToJson(
        _$ProductPosModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sku': instance.sku,
      'name': instance.name,
      'barcode': instance.barcode,
      'price': const _DoubleConverter().toJson(instance.price),
      'costPrice': const _DoubleConverter().toJson(instance.costPrice),
      'stock': const _IntConverter().toJson(instance.stock),
      'minStock': const _IntConverter().toJson(instance.minStock),
      'unit': instance.unit,
      'isActive': instance.isActive,
      'category': instance.category,
    };

_$CategoryPosModelImpl _$$CategoryPosModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CategoryPosModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      color: json['color'] as String?,
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$$CategoryPosModelImplToJson(
        _$CategoryPosModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'color': instance.color,
      'icon': instance.icon,
    };

_$PaginatedProductsModelImpl _$$PaginatedProductsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PaginatedProductsModelImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => ProductPosModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: MetaModel.fromJson(json['meta'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PaginatedProductsModelImplToJson(
        _$PaginatedProductsModelImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'meta': instance.meta,
    };

_$MetaModelImpl _$$MetaModelImplFromJson(Map<String, dynamic> json) =>
    _$MetaModelImpl(
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
    );

Map<String, dynamic> _$$MetaModelImplToJson(_$MetaModelImpl instance) =>
    <String, dynamic>{
      'total': instance.total,
      'page': instance.page,
      'limit': instance.limit,
      'totalPages': instance.totalPages,
    };
