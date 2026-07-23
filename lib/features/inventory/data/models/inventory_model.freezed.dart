// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StockSummaryModel _$StockSummaryModelFromJson(Map<String, dynamic> json) {
  return _StockSummaryModel.fromJson(json);
}

/// @nodoc
mixin _$StockSummaryModel {
  int get totalProducts => throw _privateConstructorUsedError;
  int get lowStockCount => throw _privateConstructorUsedError;
  int get outOfStockCount => throw _privateConstructorUsedError;
  List<LowStockProductModel> get lowStockProducts =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StockSummaryModelCopyWith<StockSummaryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StockSummaryModelCopyWith<$Res> {
  factory $StockSummaryModelCopyWith(
          StockSummaryModel value, $Res Function(StockSummaryModel) then) =
      _$StockSummaryModelCopyWithImpl<$Res, StockSummaryModel>;
  @useResult
  $Res call(
      {int totalProducts,
      int lowStockCount,
      int outOfStockCount,
      List<LowStockProductModel> lowStockProducts});
}

/// @nodoc
class _$StockSummaryModelCopyWithImpl<$Res, $Val extends StockSummaryModel>
    implements $StockSummaryModelCopyWith<$Res> {
  _$StockSummaryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalProducts = null,
    Object? lowStockCount = null,
    Object? outOfStockCount = null,
    Object? lowStockProducts = null,
  }) {
    return _then(_value.copyWith(
      totalProducts: null == totalProducts
          ? _value.totalProducts
          : totalProducts // ignore: cast_nullable_to_non_nullable
              as int,
      lowStockCount: null == lowStockCount
          ? _value.lowStockCount
          : lowStockCount // ignore: cast_nullable_to_non_nullable
              as int,
      outOfStockCount: null == outOfStockCount
          ? _value.outOfStockCount
          : outOfStockCount // ignore: cast_nullable_to_non_nullable
              as int,
      lowStockProducts: null == lowStockProducts
          ? _value.lowStockProducts
          : lowStockProducts // ignore: cast_nullable_to_non_nullable
              as List<LowStockProductModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StockSummaryModelImplCopyWith<$Res>
    implements $StockSummaryModelCopyWith<$Res> {
  factory _$$StockSummaryModelImplCopyWith(_$StockSummaryModelImpl value,
          $Res Function(_$StockSummaryModelImpl) then) =
      __$$StockSummaryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int totalProducts,
      int lowStockCount,
      int outOfStockCount,
      List<LowStockProductModel> lowStockProducts});
}

/// @nodoc
class __$$StockSummaryModelImplCopyWithImpl<$Res>
    extends _$StockSummaryModelCopyWithImpl<$Res, _$StockSummaryModelImpl>
    implements _$$StockSummaryModelImplCopyWith<$Res> {
  __$$StockSummaryModelImplCopyWithImpl(_$StockSummaryModelImpl _value,
      $Res Function(_$StockSummaryModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalProducts = null,
    Object? lowStockCount = null,
    Object? outOfStockCount = null,
    Object? lowStockProducts = null,
  }) {
    return _then(_$StockSummaryModelImpl(
      totalProducts: null == totalProducts
          ? _value.totalProducts
          : totalProducts // ignore: cast_nullable_to_non_nullable
              as int,
      lowStockCount: null == lowStockCount
          ? _value.lowStockCount
          : lowStockCount // ignore: cast_nullable_to_non_nullable
              as int,
      outOfStockCount: null == outOfStockCount
          ? _value.outOfStockCount
          : outOfStockCount // ignore: cast_nullable_to_non_nullable
              as int,
      lowStockProducts: null == lowStockProducts
          ? _value._lowStockProducts
          : lowStockProducts // ignore: cast_nullable_to_non_nullable
              as List<LowStockProductModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StockSummaryModelImpl implements _StockSummaryModel {
  const _$StockSummaryModelImpl(
      {required this.totalProducts,
      required this.lowStockCount,
      required this.outOfStockCount,
      required final List<LowStockProductModel> lowStockProducts})
      : _lowStockProducts = lowStockProducts;

  factory _$StockSummaryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StockSummaryModelImplFromJson(json);

  @override
  final int totalProducts;
  @override
  final int lowStockCount;
  @override
  final int outOfStockCount;
  final List<LowStockProductModel> _lowStockProducts;
  @override
  List<LowStockProductModel> get lowStockProducts {
    if (_lowStockProducts is EqualUnmodifiableListView)
      return _lowStockProducts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lowStockProducts);
  }

  @override
  String toString() {
    return 'StockSummaryModel(totalProducts: $totalProducts, lowStockCount: $lowStockCount, outOfStockCount: $outOfStockCount, lowStockProducts: $lowStockProducts)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StockSummaryModelImpl &&
            (identical(other.totalProducts, totalProducts) ||
                other.totalProducts == totalProducts) &&
            (identical(other.lowStockCount, lowStockCount) ||
                other.lowStockCount == lowStockCount) &&
            (identical(other.outOfStockCount, outOfStockCount) ||
                other.outOfStockCount == outOfStockCount) &&
            const DeepCollectionEquality()
                .equals(other._lowStockProducts, _lowStockProducts));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, totalProducts, lowStockCount,
      outOfStockCount, const DeepCollectionEquality().hash(_lowStockProducts));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StockSummaryModelImplCopyWith<_$StockSummaryModelImpl> get copyWith =>
      __$$StockSummaryModelImplCopyWithImpl<_$StockSummaryModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StockSummaryModelImplToJson(
      this,
    );
  }
}

abstract class _StockSummaryModel implements StockSummaryModel {
  const factory _StockSummaryModel(
          {required final int totalProducts,
          required final int lowStockCount,
          required final int outOfStockCount,
          required final List<LowStockProductModel> lowStockProducts}) =
      _$StockSummaryModelImpl;

  factory _StockSummaryModel.fromJson(Map<String, dynamic> json) =
      _$StockSummaryModelImpl.fromJson;

  @override
  int get totalProducts;
  @override
  int get lowStockCount;
  @override
  int get outOfStockCount;
  @override
  List<LowStockProductModel> get lowStockProducts;
  @override
  @JsonKey(ignore: true)
  _$$StockSummaryModelImplCopyWith<_$StockSummaryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LowStockProductModel _$LowStockProductModelFromJson(Map<String, dynamic> json) {
  return _LowStockProductModel.fromJson(json);
}

/// @nodoc
mixin _$LowStockProductModel {
  String get id => throw _privateConstructorUsedError;
  String get sku => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get stock => throw _privateConstructorUsedError;
  int get minStock => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  CategoryInfoModel? get category => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LowStockProductModelCopyWith<LowStockProductModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LowStockProductModelCopyWith<$Res> {
  factory $LowStockProductModelCopyWith(LowStockProductModel value,
          $Res Function(LowStockProductModel) then) =
      _$LowStockProductModelCopyWithImpl<$Res, LowStockProductModel>;
  @useResult
  $Res call(
      {String id,
      String sku,
      String name,
      int stock,
      int minStock,
      String unit,
      CategoryInfoModel? category});

  $CategoryInfoModelCopyWith<$Res>? get category;
}

/// @nodoc
class _$LowStockProductModelCopyWithImpl<$Res,
        $Val extends LowStockProductModel>
    implements $LowStockProductModelCopyWith<$Res> {
  _$LowStockProductModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? sku = null,
    Object? name = null,
    Object? stock = null,
    Object? minStock = null,
    Object? unit = null,
    Object? category = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      stock: null == stock
          ? _value.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as int,
      minStock: null == minStock
          ? _value.minStock
          : minStock // ignore: cast_nullable_to_non_nullable
              as int,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as CategoryInfoModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CategoryInfoModelCopyWith<$Res>? get category {
    if (_value.category == null) {
      return null;
    }

    return $CategoryInfoModelCopyWith<$Res>(_value.category!, (value) {
      return _then(_value.copyWith(category: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LowStockProductModelImplCopyWith<$Res>
    implements $LowStockProductModelCopyWith<$Res> {
  factory _$$LowStockProductModelImplCopyWith(_$LowStockProductModelImpl value,
          $Res Function(_$LowStockProductModelImpl) then) =
      __$$LowStockProductModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String sku,
      String name,
      int stock,
      int minStock,
      String unit,
      CategoryInfoModel? category});

  @override
  $CategoryInfoModelCopyWith<$Res>? get category;
}

/// @nodoc
class __$$LowStockProductModelImplCopyWithImpl<$Res>
    extends _$LowStockProductModelCopyWithImpl<$Res, _$LowStockProductModelImpl>
    implements _$$LowStockProductModelImplCopyWith<$Res> {
  __$$LowStockProductModelImplCopyWithImpl(_$LowStockProductModelImpl _value,
      $Res Function(_$LowStockProductModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? sku = null,
    Object? name = null,
    Object? stock = null,
    Object? minStock = null,
    Object? unit = null,
    Object? category = freezed,
  }) {
    return _then(_$LowStockProductModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      stock: null == stock
          ? _value.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as int,
      minStock: null == minStock
          ? _value.minStock
          : minStock // ignore: cast_nullable_to_non_nullable
              as int,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as CategoryInfoModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LowStockProductModelImpl implements _LowStockProductModel {
  const _$LowStockProductModelImpl(
      {required this.id,
      required this.sku,
      required this.name,
      required this.stock,
      required this.minStock,
      required this.unit,
      this.category});

  factory _$LowStockProductModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LowStockProductModelImplFromJson(json);

  @override
  final String id;
  @override
  final String sku;
  @override
  final String name;
  @override
  final int stock;
  @override
  final int minStock;
  @override
  final String unit;
  @override
  final CategoryInfoModel? category;

  @override
  String toString() {
    return 'LowStockProductModel(id: $id, sku: $sku, name: $name, stock: $stock, minStock: $minStock, unit: $unit, category: $category)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LowStockProductModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.sku, sku) || other.sku == sku) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.stock, stock) || other.stock == stock) &&
            (identical(other.minStock, minStock) ||
                other.minStock == minStock) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.category, category) ||
                other.category == category));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, sku, name, stock, minStock, unit, category);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LowStockProductModelImplCopyWith<_$LowStockProductModelImpl>
      get copyWith =>
          __$$LowStockProductModelImplCopyWithImpl<_$LowStockProductModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LowStockProductModelImplToJson(
      this,
    );
  }
}

abstract class _LowStockProductModel implements LowStockProductModel {
  const factory _LowStockProductModel(
      {required final String id,
      required final String sku,
      required final String name,
      required final int stock,
      required final int minStock,
      required final String unit,
      final CategoryInfoModel? category}) = _$LowStockProductModelImpl;

  factory _LowStockProductModel.fromJson(Map<String, dynamic> json) =
      _$LowStockProductModelImpl.fromJson;

  @override
  String get id;
  @override
  String get sku;
  @override
  String get name;
  @override
  int get stock;
  @override
  int get minStock;
  @override
  String get unit;
  @override
  CategoryInfoModel? get category;
  @override
  @JsonKey(ignore: true)
  _$$LowStockProductModelImplCopyWith<_$LowStockProductModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CategoryInfoModel _$CategoryInfoModelFromJson(Map<String, dynamic> json) {
  return _CategoryInfoModel.fromJson(json);
}

/// @nodoc
mixin _$CategoryInfoModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CategoryInfoModelCopyWith<CategoryInfoModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryInfoModelCopyWith<$Res> {
  factory $CategoryInfoModelCopyWith(
          CategoryInfoModel value, $Res Function(CategoryInfoModel) then) =
      _$CategoryInfoModelCopyWithImpl<$Res, CategoryInfoModel>;
  @useResult
  $Res call({String id, String name, String? color, String? icon});
}

/// @nodoc
class _$CategoryInfoModelCopyWithImpl<$Res, $Val extends CategoryInfoModel>
    implements $CategoryInfoModelCopyWith<$Res> {
  _$CategoryInfoModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? color = freezed,
    Object? icon = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CategoryInfoModelImplCopyWith<$Res>
    implements $CategoryInfoModelCopyWith<$Res> {
  factory _$$CategoryInfoModelImplCopyWith(_$CategoryInfoModelImpl value,
          $Res Function(_$CategoryInfoModelImpl) then) =
      __$$CategoryInfoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, String? color, String? icon});
}

/// @nodoc
class __$$CategoryInfoModelImplCopyWithImpl<$Res>
    extends _$CategoryInfoModelCopyWithImpl<$Res, _$CategoryInfoModelImpl>
    implements _$$CategoryInfoModelImplCopyWith<$Res> {
  __$$CategoryInfoModelImplCopyWithImpl(_$CategoryInfoModelImpl _value,
      $Res Function(_$CategoryInfoModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? color = freezed,
    Object? icon = freezed,
  }) {
    return _then(_$CategoryInfoModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryInfoModelImpl implements _CategoryInfoModel {
  const _$CategoryInfoModelImpl(
      {required this.id, required this.name, this.color, this.icon});

  factory _$CategoryInfoModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryInfoModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? color;
  @override
  final String? icon;

  @override
  String toString() {
    return 'CategoryInfoModel(id: $id, name: $name, color: $color, icon: $icon)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryInfoModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, color, icon);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryInfoModelImplCopyWith<_$CategoryInfoModelImpl> get copyWith =>
      __$$CategoryInfoModelImplCopyWithImpl<_$CategoryInfoModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryInfoModelImplToJson(
      this,
    );
  }
}

abstract class _CategoryInfoModel implements CategoryInfoModel {
  const factory _CategoryInfoModel(
      {required final String id,
      required final String name,
      final String? color,
      final String? icon}) = _$CategoryInfoModelImpl;

  factory _CategoryInfoModel.fromJson(Map<String, dynamic> json) =
      _$CategoryInfoModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get color;
  @override
  String? get icon;
  @override
  @JsonKey(ignore: true)
  _$$CategoryInfoModelImplCopyWith<_$CategoryInfoModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StockMutationModel _$StockMutationModelFromJson(Map<String, dynamic> json) {
  return _StockMutationModel.fromJson(json);
}

/// @nodoc
mixin _$StockMutationModel {
  String get id => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  int get qty => throw _privateConstructorUsedError;
  int get qtyBefore => throw _privateConstructorUsedError;
  int get qtyAfter => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  String get productId => throw _privateConstructorUsedError;
  ProductInfoModel? get product => throw _privateConstructorUsedError;
  BranchInfoModel? get branch => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StockMutationModelCopyWith<StockMutationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StockMutationModelCopyWith<$Res> {
  factory $StockMutationModelCopyWith(
          StockMutationModel value, $Res Function(StockMutationModel) then) =
      _$StockMutationModelCopyWithImpl<$Res, StockMutationModel>;
  @useResult
  $Res call(
      {String id,
      String type,
      int qty,
      int qtyBefore,
      int qtyAfter,
      String? notes,
      String createdAt,
      String productId,
      ProductInfoModel? product,
      BranchInfoModel? branch});

  $ProductInfoModelCopyWith<$Res>? get product;
  $BranchInfoModelCopyWith<$Res>? get branch;
}

/// @nodoc
class _$StockMutationModelCopyWithImpl<$Res, $Val extends StockMutationModel>
    implements $StockMutationModelCopyWith<$Res> {
  _$StockMutationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? qty = null,
    Object? qtyBefore = null,
    Object? qtyAfter = null,
    Object? notes = freezed,
    Object? createdAt = null,
    Object? productId = null,
    Object? product = freezed,
    Object? branch = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      qty: null == qty
          ? _value.qty
          : qty // ignore: cast_nullable_to_non_nullable
              as int,
      qtyBefore: null == qtyBefore
          ? _value.qtyBefore
          : qtyBefore // ignore: cast_nullable_to_non_nullable
              as int,
      qtyAfter: null == qtyAfter
          ? _value.qtyAfter
          : qtyAfter // ignore: cast_nullable_to_non_nullable
              as int,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      product: freezed == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as ProductInfoModel?,
      branch: freezed == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as BranchInfoModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ProductInfoModelCopyWith<$Res>? get product {
    if (_value.product == null) {
      return null;
    }

    return $ProductInfoModelCopyWith<$Res>(_value.product!, (value) {
      return _then(_value.copyWith(product: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $BranchInfoModelCopyWith<$Res>? get branch {
    if (_value.branch == null) {
      return null;
    }

    return $BranchInfoModelCopyWith<$Res>(_value.branch!, (value) {
      return _then(_value.copyWith(branch: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$StockMutationModelImplCopyWith<$Res>
    implements $StockMutationModelCopyWith<$Res> {
  factory _$$StockMutationModelImplCopyWith(_$StockMutationModelImpl value,
          $Res Function(_$StockMutationModelImpl) then) =
      __$$StockMutationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String type,
      int qty,
      int qtyBefore,
      int qtyAfter,
      String? notes,
      String createdAt,
      String productId,
      ProductInfoModel? product,
      BranchInfoModel? branch});

  @override
  $ProductInfoModelCopyWith<$Res>? get product;
  @override
  $BranchInfoModelCopyWith<$Res>? get branch;
}

/// @nodoc
class __$$StockMutationModelImplCopyWithImpl<$Res>
    extends _$StockMutationModelCopyWithImpl<$Res, _$StockMutationModelImpl>
    implements _$$StockMutationModelImplCopyWith<$Res> {
  __$$StockMutationModelImplCopyWithImpl(_$StockMutationModelImpl _value,
      $Res Function(_$StockMutationModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? qty = null,
    Object? qtyBefore = null,
    Object? qtyAfter = null,
    Object? notes = freezed,
    Object? createdAt = null,
    Object? productId = null,
    Object? product = freezed,
    Object? branch = freezed,
  }) {
    return _then(_$StockMutationModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      qty: null == qty
          ? _value.qty
          : qty // ignore: cast_nullable_to_non_nullable
              as int,
      qtyBefore: null == qtyBefore
          ? _value.qtyBefore
          : qtyBefore // ignore: cast_nullable_to_non_nullable
              as int,
      qtyAfter: null == qtyAfter
          ? _value.qtyAfter
          : qtyAfter // ignore: cast_nullable_to_non_nullable
              as int,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      product: freezed == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as ProductInfoModel?,
      branch: freezed == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as BranchInfoModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StockMutationModelImpl implements _StockMutationModel {
  const _$StockMutationModelImpl(
      {required this.id,
      required this.type,
      required this.qty,
      required this.qtyBefore,
      required this.qtyAfter,
      this.notes,
      required this.createdAt,
      required this.productId,
      this.product,
      this.branch});

  factory _$StockMutationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StockMutationModelImplFromJson(json);

  @override
  final String id;
  @override
  final String type;
  @override
  final int qty;
  @override
  final int qtyBefore;
  @override
  final int qtyAfter;
  @override
  final String? notes;
  @override
  final String createdAt;
  @override
  final String productId;
  @override
  final ProductInfoModel? product;
  @override
  final BranchInfoModel? branch;

  @override
  String toString() {
    return 'StockMutationModel(id: $id, type: $type, qty: $qty, qtyBefore: $qtyBefore, qtyAfter: $qtyAfter, notes: $notes, createdAt: $createdAt, productId: $productId, product: $product, branch: $branch)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StockMutationModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.qty, qty) || other.qty == qty) &&
            (identical(other.qtyBefore, qtyBefore) ||
                other.qtyBefore == qtyBefore) &&
            (identical(other.qtyAfter, qtyAfter) ||
                other.qtyAfter == qtyAfter) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.product, product) || other.product == product) &&
            (identical(other.branch, branch) || other.branch == branch));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, type, qty, qtyBefore,
      qtyAfter, notes, createdAt, productId, product, branch);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StockMutationModelImplCopyWith<_$StockMutationModelImpl> get copyWith =>
      __$$StockMutationModelImplCopyWithImpl<_$StockMutationModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StockMutationModelImplToJson(
      this,
    );
  }
}

abstract class _StockMutationModel implements StockMutationModel {
  const factory _StockMutationModel(
      {required final String id,
      required final String type,
      required final int qty,
      required final int qtyBefore,
      required final int qtyAfter,
      final String? notes,
      required final String createdAt,
      required final String productId,
      final ProductInfoModel? product,
      final BranchInfoModel? branch}) = _$StockMutationModelImpl;

  factory _StockMutationModel.fromJson(Map<String, dynamic> json) =
      _$StockMutationModelImpl.fromJson;

  @override
  String get id;
  @override
  String get type;
  @override
  int get qty;
  @override
  int get qtyBefore;
  @override
  int get qtyAfter;
  @override
  String? get notes;
  @override
  String get createdAt;
  @override
  String get productId;
  @override
  ProductInfoModel? get product;
  @override
  BranchInfoModel? get branch;
  @override
  @JsonKey(ignore: true)
  _$$StockMutationModelImplCopyWith<_$StockMutationModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProductInfoModel _$ProductInfoModelFromJson(Map<String, dynamic> json) {
  return _ProductInfoModel.fromJson(json);
}

/// @nodoc
mixin _$ProductInfoModel {
  String get id => throw _privateConstructorUsedError;
  String get sku => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductInfoModelCopyWith<ProductInfoModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductInfoModelCopyWith<$Res> {
  factory $ProductInfoModelCopyWith(
          ProductInfoModel value, $Res Function(ProductInfoModel) then) =
      _$ProductInfoModelCopyWithImpl<$Res, ProductInfoModel>;
  @useResult
  $Res call({String id, String sku, String name, String unit});
}

/// @nodoc
class _$ProductInfoModelCopyWithImpl<$Res, $Val extends ProductInfoModel>
    implements $ProductInfoModelCopyWith<$Res> {
  _$ProductInfoModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? sku = null,
    Object? name = null,
    Object? unit = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductInfoModelImplCopyWith<$Res>
    implements $ProductInfoModelCopyWith<$Res> {
  factory _$$ProductInfoModelImplCopyWith(_$ProductInfoModelImpl value,
          $Res Function(_$ProductInfoModelImpl) then) =
      __$$ProductInfoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String sku, String name, String unit});
}

/// @nodoc
class __$$ProductInfoModelImplCopyWithImpl<$Res>
    extends _$ProductInfoModelCopyWithImpl<$Res, _$ProductInfoModelImpl>
    implements _$$ProductInfoModelImplCopyWith<$Res> {
  __$$ProductInfoModelImplCopyWithImpl(_$ProductInfoModelImpl _value,
      $Res Function(_$ProductInfoModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? sku = null,
    Object? name = null,
    Object? unit = null,
  }) {
    return _then(_$ProductInfoModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductInfoModelImpl implements _ProductInfoModel {
  const _$ProductInfoModelImpl(
      {required this.id,
      required this.sku,
      required this.name,
      this.unit = 'pcs'});

  factory _$ProductInfoModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductInfoModelImplFromJson(json);

  @override
  final String id;
  @override
  final String sku;
  @override
  final String name;
  @override
  @JsonKey()
  final String unit;

  @override
  String toString() {
    return 'ProductInfoModel(id: $id, sku: $sku, name: $name, unit: $unit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductInfoModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.sku, sku) || other.sku == sku) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.unit, unit) || other.unit == unit));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, sku, name, unit);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductInfoModelImplCopyWith<_$ProductInfoModelImpl> get copyWith =>
      __$$ProductInfoModelImplCopyWithImpl<_$ProductInfoModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductInfoModelImplToJson(
      this,
    );
  }
}

abstract class _ProductInfoModel implements ProductInfoModel {
  const factory _ProductInfoModel(
      {required final String id,
      required final String sku,
      required final String name,
      final String unit}) = _$ProductInfoModelImpl;

  factory _ProductInfoModel.fromJson(Map<String, dynamic> json) =
      _$ProductInfoModelImpl.fromJson;

  @override
  String get id;
  @override
  String get sku;
  @override
  String get name;
  @override
  String get unit;
  @override
  @JsonKey(ignore: true)
  _$$ProductInfoModelImplCopyWith<_$ProductInfoModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BranchInfoModel _$BranchInfoModelFromJson(Map<String, dynamic> json) {
  return _BranchInfoModel.fromJson(json);
}

/// @nodoc
mixin _$BranchInfoModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BranchInfoModelCopyWith<BranchInfoModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BranchInfoModelCopyWith<$Res> {
  factory $BranchInfoModelCopyWith(
          BranchInfoModel value, $Res Function(BranchInfoModel) then) =
      _$BranchInfoModelCopyWithImpl<$Res, BranchInfoModel>;
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class _$BranchInfoModelCopyWithImpl<$Res, $Val extends BranchInfoModel>
    implements $BranchInfoModelCopyWith<$Res> {
  _$BranchInfoModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BranchInfoModelImplCopyWith<$Res>
    implements $BranchInfoModelCopyWith<$Res> {
  factory _$$BranchInfoModelImplCopyWith(_$BranchInfoModelImpl value,
          $Res Function(_$BranchInfoModelImpl) then) =
      __$$BranchInfoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class __$$BranchInfoModelImplCopyWithImpl<$Res>
    extends _$BranchInfoModelCopyWithImpl<$Res, _$BranchInfoModelImpl>
    implements _$$BranchInfoModelImplCopyWith<$Res> {
  __$$BranchInfoModelImplCopyWithImpl(
      _$BranchInfoModelImpl _value, $Res Function(_$BranchInfoModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$BranchInfoModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BranchInfoModelImpl implements _BranchInfoModel {
  const _$BranchInfoModelImpl({required this.id, required this.name});

  factory _$BranchInfoModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BranchInfoModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;

  @override
  String toString() {
    return 'BranchInfoModel(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BranchInfoModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BranchInfoModelImplCopyWith<_$BranchInfoModelImpl> get copyWith =>
      __$$BranchInfoModelImplCopyWithImpl<_$BranchInfoModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BranchInfoModelImplToJson(
      this,
    );
  }
}

abstract class _BranchInfoModel implements BranchInfoModel {
  const factory _BranchInfoModel(
      {required final String id,
      required final String name}) = _$BranchInfoModelImpl;

  factory _BranchInfoModel.fromJson(Map<String, dynamic> json) =
      _$BranchInfoModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$BranchInfoModelImplCopyWith<_$BranchInfoModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MutationListResponse _$MutationListResponseFromJson(Map<String, dynamic> json) {
  return _MutationListResponse.fromJson(json);
}

/// @nodoc
mixin _$MutationListResponse {
  List<StockMutationModel> get data => throw _privateConstructorUsedError;
  MutationMeta get meta => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MutationListResponseCopyWith<MutationListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MutationListResponseCopyWith<$Res> {
  factory $MutationListResponseCopyWith(MutationListResponse value,
          $Res Function(MutationListResponse) then) =
      _$MutationListResponseCopyWithImpl<$Res, MutationListResponse>;
  @useResult
  $Res call({List<StockMutationModel> data, MutationMeta meta});

  $MutationMetaCopyWith<$Res> get meta;
}

/// @nodoc
class _$MutationListResponseCopyWithImpl<$Res,
        $Val extends MutationListResponse>
    implements $MutationListResponseCopyWith<$Res> {
  _$MutationListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? meta = null,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<StockMutationModel>,
      meta: null == meta
          ? _value.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as MutationMeta,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MutationMetaCopyWith<$Res> get meta {
    return $MutationMetaCopyWith<$Res>(_value.meta, (value) {
      return _then(_value.copyWith(meta: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MutationListResponseImplCopyWith<$Res>
    implements $MutationListResponseCopyWith<$Res> {
  factory _$$MutationListResponseImplCopyWith(_$MutationListResponseImpl value,
          $Res Function(_$MutationListResponseImpl) then) =
      __$$MutationListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<StockMutationModel> data, MutationMeta meta});

  @override
  $MutationMetaCopyWith<$Res> get meta;
}

/// @nodoc
class __$$MutationListResponseImplCopyWithImpl<$Res>
    extends _$MutationListResponseCopyWithImpl<$Res, _$MutationListResponseImpl>
    implements _$$MutationListResponseImplCopyWith<$Res> {
  __$$MutationListResponseImplCopyWithImpl(_$MutationListResponseImpl _value,
      $Res Function(_$MutationListResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? meta = null,
  }) {
    return _then(_$MutationListResponseImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<StockMutationModel>,
      meta: null == meta
          ? _value.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as MutationMeta,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MutationListResponseImpl implements _MutationListResponse {
  const _$MutationListResponseImpl(
      {required final List<StockMutationModel> data, required this.meta})
      : _data = data;

  factory _$MutationListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$MutationListResponseImplFromJson(json);

  final List<StockMutationModel> _data;
  @override
  List<StockMutationModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final MutationMeta meta;

  @override
  String toString() {
    return 'MutationListResponse(data: $data, meta: $meta)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MutationListResponseImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.meta, meta) || other.meta == meta));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_data), meta);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MutationListResponseImplCopyWith<_$MutationListResponseImpl>
      get copyWith =>
          __$$MutationListResponseImplCopyWithImpl<_$MutationListResponseImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MutationListResponseImplToJson(
      this,
    );
  }
}

abstract class _MutationListResponse implements MutationListResponse {
  const factory _MutationListResponse(
      {required final List<StockMutationModel> data,
      required final MutationMeta meta}) = _$MutationListResponseImpl;

  factory _MutationListResponse.fromJson(Map<String, dynamic> json) =
      _$MutationListResponseImpl.fromJson;

  @override
  List<StockMutationModel> get data;
  @override
  MutationMeta get meta;
  @override
  @JsonKey(ignore: true)
  _$$MutationListResponseImplCopyWith<_$MutationListResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

MutationMeta _$MutationMetaFromJson(Map<String, dynamic> json) {
  return _MutationMeta.fromJson(json);
}

/// @nodoc
mixin _$MutationMeta {
  int get total => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get limit => throw _privateConstructorUsedError;
  int get totalPages => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MutationMetaCopyWith<MutationMeta> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MutationMetaCopyWith<$Res> {
  factory $MutationMetaCopyWith(
          MutationMeta value, $Res Function(MutationMeta) then) =
      _$MutationMetaCopyWithImpl<$Res, MutationMeta>;
  @useResult
  $Res call({int total, int page, int limit, int totalPages});
}

/// @nodoc
class _$MutationMetaCopyWithImpl<$Res, $Val extends MutationMeta>
    implements $MutationMetaCopyWith<$Res> {
  _$MutationMetaCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? total = null,
    Object? page = null,
    Object? limit = null,
    Object? totalPages = null,
  }) {
    return _then(_value.copyWith(
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      limit: null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int,
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MutationMetaImplCopyWith<$Res>
    implements $MutationMetaCopyWith<$Res> {
  factory _$$MutationMetaImplCopyWith(
          _$MutationMetaImpl value, $Res Function(_$MutationMetaImpl) then) =
      __$$MutationMetaImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int total, int page, int limit, int totalPages});
}

/// @nodoc
class __$$MutationMetaImplCopyWithImpl<$Res>
    extends _$MutationMetaCopyWithImpl<$Res, _$MutationMetaImpl>
    implements _$$MutationMetaImplCopyWith<$Res> {
  __$$MutationMetaImplCopyWithImpl(
      _$MutationMetaImpl _value, $Res Function(_$MutationMetaImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? total = null,
    Object? page = null,
    Object? limit = null,
    Object? totalPages = null,
  }) {
    return _then(_$MutationMetaImpl(
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      limit: null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int,
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MutationMetaImpl implements _MutationMeta {
  const _$MutationMetaImpl(
      {required this.total,
      required this.page,
      required this.limit,
      required this.totalPages});

  factory _$MutationMetaImpl.fromJson(Map<String, dynamic> json) =>
      _$$MutationMetaImplFromJson(json);

  @override
  final int total;
  @override
  final int page;
  @override
  final int limit;
  @override
  final int totalPages;

  @override
  String toString() {
    return 'MutationMeta(total: $total, page: $page, limit: $limit, totalPages: $totalPages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MutationMetaImpl &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.totalPages, totalPages) ||
                other.totalPages == totalPages));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, total, page, limit, totalPages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MutationMetaImplCopyWith<_$MutationMetaImpl> get copyWith =>
      __$$MutationMetaImplCopyWithImpl<_$MutationMetaImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MutationMetaImplToJson(
      this,
    );
  }
}

abstract class _MutationMeta implements MutationMeta {
  const factory _MutationMeta(
      {required final int total,
      required final int page,
      required final int limit,
      required final int totalPages}) = _$MutationMetaImpl;

  factory _MutationMeta.fromJson(Map<String, dynamic> json) =
      _$MutationMetaImpl.fromJson;

  @override
  int get total;
  @override
  int get page;
  @override
  int get limit;
  @override
  int get totalPages;
  @override
  @JsonKey(ignore: true)
  _$$MutationMetaImplCopyWith<_$MutationMetaImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AdjustStockResultModel _$AdjustStockResultModelFromJson(
    Map<String, dynamic> json) {
  return _AdjustStockResultModel.fromJson(json);
}

/// @nodoc
mixin _$AdjustStockResultModel {
  AdjustedProductModel get product => throw _privateConstructorUsedError;
  StockMutationModel get mutation => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AdjustStockResultModelCopyWith<AdjustStockResultModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdjustStockResultModelCopyWith<$Res> {
  factory $AdjustStockResultModelCopyWith(AdjustStockResultModel value,
          $Res Function(AdjustStockResultModel) then) =
      _$AdjustStockResultModelCopyWithImpl<$Res, AdjustStockResultModel>;
  @useResult
  $Res call({AdjustedProductModel product, StockMutationModel mutation});

  $AdjustedProductModelCopyWith<$Res> get product;
  $StockMutationModelCopyWith<$Res> get mutation;
}

/// @nodoc
class _$AdjustStockResultModelCopyWithImpl<$Res,
        $Val extends AdjustStockResultModel>
    implements $AdjustStockResultModelCopyWith<$Res> {
  _$AdjustStockResultModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? product = null,
    Object? mutation = null,
  }) {
    return _then(_value.copyWith(
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as AdjustedProductModel,
      mutation: null == mutation
          ? _value.mutation
          : mutation // ignore: cast_nullable_to_non_nullable
              as StockMutationModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $AdjustedProductModelCopyWith<$Res> get product {
    return $AdjustedProductModelCopyWith<$Res>(_value.product, (value) {
      return _then(_value.copyWith(product: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $StockMutationModelCopyWith<$Res> get mutation {
    return $StockMutationModelCopyWith<$Res>(_value.mutation, (value) {
      return _then(_value.copyWith(mutation: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AdjustStockResultModelImplCopyWith<$Res>
    implements $AdjustStockResultModelCopyWith<$Res> {
  factory _$$AdjustStockResultModelImplCopyWith(
          _$AdjustStockResultModelImpl value,
          $Res Function(_$AdjustStockResultModelImpl) then) =
      __$$AdjustStockResultModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({AdjustedProductModel product, StockMutationModel mutation});

  @override
  $AdjustedProductModelCopyWith<$Res> get product;
  @override
  $StockMutationModelCopyWith<$Res> get mutation;
}

/// @nodoc
class __$$AdjustStockResultModelImplCopyWithImpl<$Res>
    extends _$AdjustStockResultModelCopyWithImpl<$Res,
        _$AdjustStockResultModelImpl>
    implements _$$AdjustStockResultModelImplCopyWith<$Res> {
  __$$AdjustStockResultModelImplCopyWithImpl(
      _$AdjustStockResultModelImpl _value,
      $Res Function(_$AdjustStockResultModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? product = null,
    Object? mutation = null,
  }) {
    return _then(_$AdjustStockResultModelImpl(
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as AdjustedProductModel,
      mutation: null == mutation
          ? _value.mutation
          : mutation // ignore: cast_nullable_to_non_nullable
              as StockMutationModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AdjustStockResultModelImpl implements _AdjustStockResultModel {
  const _$AdjustStockResultModelImpl(
      {required this.product, required this.mutation});

  factory _$AdjustStockResultModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdjustStockResultModelImplFromJson(json);

  @override
  final AdjustedProductModel product;
  @override
  final StockMutationModel mutation;

  @override
  String toString() {
    return 'AdjustStockResultModel(product: $product, mutation: $mutation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdjustStockResultModelImpl &&
            (identical(other.product, product) || other.product == product) &&
            (identical(other.mutation, mutation) ||
                other.mutation == mutation));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, product, mutation);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AdjustStockResultModelImplCopyWith<_$AdjustStockResultModelImpl>
      get copyWith => __$$AdjustStockResultModelImplCopyWithImpl<
          _$AdjustStockResultModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdjustStockResultModelImplToJson(
      this,
    );
  }
}

abstract class _AdjustStockResultModel implements AdjustStockResultModel {
  const factory _AdjustStockResultModel(
          {required final AdjustedProductModel product,
          required final StockMutationModel mutation}) =
      _$AdjustStockResultModelImpl;

  factory _AdjustStockResultModel.fromJson(Map<String, dynamic> json) =
      _$AdjustStockResultModelImpl.fromJson;

  @override
  AdjustedProductModel get product;
  @override
  StockMutationModel get mutation;
  @override
  @JsonKey(ignore: true)
  _$$AdjustStockResultModelImplCopyWith<_$AdjustStockResultModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AdjustedProductModel _$AdjustedProductModelFromJson(Map<String, dynamic> json) {
  return _AdjustedProductModel.fromJson(json);
}

/// @nodoc
mixin _$AdjustedProductModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get sku => throw _privateConstructorUsedError;
  int get stock => throw _privateConstructorUsedError;
  int get minStock => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AdjustedProductModelCopyWith<AdjustedProductModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdjustedProductModelCopyWith<$Res> {
  factory $AdjustedProductModelCopyWith(AdjustedProductModel value,
          $Res Function(AdjustedProductModel) then) =
      _$AdjustedProductModelCopyWithImpl<$Res, AdjustedProductModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      String sku,
      int stock,
      int minStock,
      String unit});
}

/// @nodoc
class _$AdjustedProductModelCopyWithImpl<$Res,
        $Val extends AdjustedProductModel>
    implements $AdjustedProductModelCopyWith<$Res> {
  _$AdjustedProductModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? sku = null,
    Object? stock = null,
    Object? minStock = null,
    Object? unit = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as String,
      stock: null == stock
          ? _value.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as int,
      minStock: null == minStock
          ? _value.minStock
          : minStock // ignore: cast_nullable_to_non_nullable
              as int,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AdjustedProductModelImplCopyWith<$Res>
    implements $AdjustedProductModelCopyWith<$Res> {
  factory _$$AdjustedProductModelImplCopyWith(_$AdjustedProductModelImpl value,
          $Res Function(_$AdjustedProductModelImpl) then) =
      __$$AdjustedProductModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String sku,
      int stock,
      int minStock,
      String unit});
}

/// @nodoc
class __$$AdjustedProductModelImplCopyWithImpl<$Res>
    extends _$AdjustedProductModelCopyWithImpl<$Res, _$AdjustedProductModelImpl>
    implements _$$AdjustedProductModelImplCopyWith<$Res> {
  __$$AdjustedProductModelImplCopyWithImpl(_$AdjustedProductModelImpl _value,
      $Res Function(_$AdjustedProductModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? sku = null,
    Object? stock = null,
    Object? minStock = null,
    Object? unit = null,
  }) {
    return _then(_$AdjustedProductModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as String,
      stock: null == stock
          ? _value.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as int,
      minStock: null == minStock
          ? _value.minStock
          : minStock // ignore: cast_nullable_to_non_nullable
              as int,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AdjustedProductModelImpl implements _AdjustedProductModel {
  const _$AdjustedProductModelImpl(
      {required this.id,
      required this.name,
      required this.sku,
      required this.stock,
      required this.minStock,
      required this.unit});

  factory _$AdjustedProductModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdjustedProductModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String sku;
  @override
  final int stock;
  @override
  final int minStock;
  @override
  final String unit;

  @override
  String toString() {
    return 'AdjustedProductModel(id: $id, name: $name, sku: $sku, stock: $stock, minStock: $minStock, unit: $unit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdjustedProductModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.sku, sku) || other.sku == sku) &&
            (identical(other.stock, stock) || other.stock == stock) &&
            (identical(other.minStock, minStock) ||
                other.minStock == minStock) &&
            (identical(other.unit, unit) || other.unit == unit));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, sku, stock, minStock, unit);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AdjustedProductModelImplCopyWith<_$AdjustedProductModelImpl>
      get copyWith =>
          __$$AdjustedProductModelImplCopyWithImpl<_$AdjustedProductModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdjustedProductModelImplToJson(
      this,
    );
  }
}

abstract class _AdjustedProductModel implements AdjustedProductModel {
  const factory _AdjustedProductModel(
      {required final String id,
      required final String name,
      required final String sku,
      required final int stock,
      required final int minStock,
      required final String unit}) = _$AdjustedProductModelImpl;

  factory _AdjustedProductModel.fromJson(Map<String, dynamic> json) =
      _$AdjustedProductModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get sku;
  @override
  int get stock;
  @override
  int get minStock;
  @override
  String get unit;
  @override
  @JsonKey(ignore: true)
  _$$AdjustedProductModelImplCopyWith<_$AdjustedProductModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
