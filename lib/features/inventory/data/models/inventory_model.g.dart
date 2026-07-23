// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StockSummaryModelImpl _$$StockSummaryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$StockSummaryModelImpl(
      totalProducts: (json['totalProducts'] as num).toInt(),
      lowStockCount: (json['lowStockCount'] as num).toInt(),
      outOfStockCount: (json['outOfStockCount'] as num).toInt(),
      lowStockProducts: (json['lowStockProducts'] as List<dynamic>)
          .map((e) => LowStockProductModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$StockSummaryModelImplToJson(
        _$StockSummaryModelImpl instance) =>
    <String, dynamic>{
      'totalProducts': instance.totalProducts,
      'lowStockCount': instance.lowStockCount,
      'outOfStockCount': instance.outOfStockCount,
      'lowStockProducts': instance.lowStockProducts,
    };

_$LowStockProductModelImpl _$$LowStockProductModelImplFromJson(
        Map<String, dynamic> json) =>
    _$LowStockProductModelImpl(
      id: json['id'] as String,
      sku: json['sku'] as String,
      name: json['name'] as String,
      stock: (json['stock'] as num).toInt(),
      minStock: (json['minStock'] as num).toInt(),
      unit: json['unit'] as String,
      category: json['category'] == null
          ? null
          : CategoryInfoModel.fromJson(
              json['category'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$LowStockProductModelImplToJson(
        _$LowStockProductModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sku': instance.sku,
      'name': instance.name,
      'stock': instance.stock,
      'minStock': instance.minStock,
      'unit': instance.unit,
      'category': instance.category,
    };

_$CategoryInfoModelImpl _$$CategoryInfoModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CategoryInfoModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      color: json['color'] as String?,
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$$CategoryInfoModelImplToJson(
        _$CategoryInfoModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'color': instance.color,
      'icon': instance.icon,
    };

_$StockMutationModelImpl _$$StockMutationModelImplFromJson(
        Map<String, dynamic> json) =>
    _$StockMutationModelImpl(
      id: json['id'] as String,
      type: json['type'] as String,
      qty: (json['qty'] as num).toInt(),
      qtyBefore: (json['qtyBefore'] as num).toInt(),
      qtyAfter: (json['qtyAfter'] as num).toInt(),
      notes: json['notes'] as String?,
      createdAt: json['createdAt'] as String,
      productId: json['productId'] as String,
      product: json['product'] == null
          ? null
          : ProductInfoModel.fromJson(json['product'] as Map<String, dynamic>),
      branch: json['branch'] == null
          ? null
          : BranchInfoModel.fromJson(json['branch'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$StockMutationModelImplToJson(
        _$StockMutationModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'qty': instance.qty,
      'qtyBefore': instance.qtyBefore,
      'qtyAfter': instance.qtyAfter,
      'notes': instance.notes,
      'createdAt': instance.createdAt,
      'productId': instance.productId,
      'product': instance.product,
      'branch': instance.branch,
    };

_$ProductInfoModelImpl _$$ProductInfoModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductInfoModelImpl(
      id: json['id'] as String,
      sku: json['sku'] as String,
      name: json['name'] as String,
      unit: json['unit'] as String? ?? 'pcs',
    );

Map<String, dynamic> _$$ProductInfoModelImplToJson(
        _$ProductInfoModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sku': instance.sku,
      'name': instance.name,
      'unit': instance.unit,
    };

_$BranchInfoModelImpl _$$BranchInfoModelImplFromJson(
        Map<String, dynamic> json) =>
    _$BranchInfoModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$$BranchInfoModelImplToJson(
        _$BranchInfoModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

_$MutationListResponseImpl _$$MutationListResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$MutationListResponseImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => StockMutationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: MutationMeta.fromJson(json['meta'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$MutationListResponseImplToJson(
        _$MutationListResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'meta': instance.meta,
    };

_$MutationMetaImpl _$$MutationMetaImplFromJson(Map<String, dynamic> json) =>
    _$MutationMetaImpl(
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
    );

Map<String, dynamic> _$$MutationMetaImplToJson(_$MutationMetaImpl instance) =>
    <String, dynamic>{
      'total': instance.total,
      'page': instance.page,
      'limit': instance.limit,
      'totalPages': instance.totalPages,
    };

_$AdjustStockResultModelImpl _$$AdjustStockResultModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AdjustStockResultModelImpl(
      product: AdjustedProductModel.fromJson(
          json['product'] as Map<String, dynamic>),
      mutation:
          StockMutationModel.fromJson(json['mutation'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$AdjustStockResultModelImplToJson(
        _$AdjustStockResultModelImpl instance) =>
    <String, dynamic>{
      'product': instance.product,
      'mutation': instance.mutation,
    };

_$AdjustedProductModelImpl _$$AdjustedProductModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AdjustedProductModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      sku: json['sku'] as String,
      stock: (json['stock'] as num).toInt(),
      minStock: (json['minStock'] as num).toInt(),
      unit: json['unit'] as String,
    );

Map<String, dynamic> _$$AdjustedProductModelImplToJson(
        _$AdjustedProductModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'sku': instance.sku,
      'stock': instance.stock,
      'minStock': instance.minStock,
      'unit': instance.unit,
    };
