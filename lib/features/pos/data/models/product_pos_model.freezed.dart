// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_pos_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProductPosModel _$ProductPosModelFromJson(Map<String, dynamic> json) {
  return _ProductPosModel.fromJson(json);
}

/// @nodoc
mixin _$ProductPosModel {
  String get id => throw _privateConstructorUsedError;
  String get sku => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get barcode => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get price => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get costPrice => throw _privateConstructorUsedError;
  @_IntConverter()
  int get stock => throw _privateConstructorUsedError;
  @_IntConverter()
  int get minStock => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  CategoryPosModel? get category => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductPosModelCopyWith<ProductPosModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductPosModelCopyWith<$Res> {
  factory $ProductPosModelCopyWith(
          ProductPosModel value, $Res Function(ProductPosModel) then) =
      _$ProductPosModelCopyWithImpl<$Res, ProductPosModel>;
  @useResult
  $Res call(
      {String id,
      String sku,
      String name,
      String? barcode,
      @_DoubleConverter() double price,
      @_DoubleConverter() double costPrice,
      @_IntConverter() int stock,
      @_IntConverter() int minStock,
      String unit,
      bool isActive,
      CategoryPosModel? category});

  $CategoryPosModelCopyWith<$Res>? get category;
}

/// @nodoc
class _$ProductPosModelCopyWithImpl<$Res, $Val extends ProductPosModel>
    implements $ProductPosModelCopyWith<$Res> {
  _$ProductPosModelCopyWithImpl(this._value, this._then);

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
    Object? barcode = freezed,
    Object? price = null,
    Object? costPrice = null,
    Object? stock = null,
    Object? minStock = null,
    Object? unit = null,
    Object? isActive = null,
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
      barcode: freezed == barcode
          ? _value.barcode
          : barcode // ignore: cast_nullable_to_non_nullable
              as String?,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      costPrice: null == costPrice
          ? _value.costPrice
          : costPrice // ignore: cast_nullable_to_non_nullable
              as double,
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
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as CategoryPosModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CategoryPosModelCopyWith<$Res>? get category {
    if (_value.category == null) {
      return null;
    }

    return $CategoryPosModelCopyWith<$Res>(_value.category!, (value) {
      return _then(_value.copyWith(category: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ProductPosModelImplCopyWith<$Res>
    implements $ProductPosModelCopyWith<$Res> {
  factory _$$ProductPosModelImplCopyWith(_$ProductPosModelImpl value,
          $Res Function(_$ProductPosModelImpl) then) =
      __$$ProductPosModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String sku,
      String name,
      String? barcode,
      @_DoubleConverter() double price,
      @_DoubleConverter() double costPrice,
      @_IntConverter() int stock,
      @_IntConverter() int minStock,
      String unit,
      bool isActive,
      CategoryPosModel? category});

  @override
  $CategoryPosModelCopyWith<$Res>? get category;
}

/// @nodoc
class __$$ProductPosModelImplCopyWithImpl<$Res>
    extends _$ProductPosModelCopyWithImpl<$Res, _$ProductPosModelImpl>
    implements _$$ProductPosModelImplCopyWith<$Res> {
  __$$ProductPosModelImplCopyWithImpl(
      _$ProductPosModelImpl _value, $Res Function(_$ProductPosModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? sku = null,
    Object? name = null,
    Object? barcode = freezed,
    Object? price = null,
    Object? costPrice = null,
    Object? stock = null,
    Object? minStock = null,
    Object? unit = null,
    Object? isActive = null,
    Object? category = freezed,
  }) {
    return _then(_$ProductPosModelImpl(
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
      barcode: freezed == barcode
          ? _value.barcode
          : barcode // ignore: cast_nullable_to_non_nullable
              as String?,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      costPrice: null == costPrice
          ? _value.costPrice
          : costPrice // ignore: cast_nullable_to_non_nullable
              as double,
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
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as CategoryPosModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductPosModelImpl implements _ProductPosModel {
  const _$ProductPosModelImpl(
      {required this.id,
      required this.sku,
      required this.name,
      this.barcode,
      @_DoubleConverter() required this.price,
      @_DoubleConverter() this.costPrice = 0.0,
      @_IntConverter() required this.stock,
      @_IntConverter() this.minStock = 5,
      this.unit = 'pcs',
      this.isActive = true,
      this.category});

  factory _$ProductPosModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductPosModelImplFromJson(json);

  @override
  final String id;
  @override
  final String sku;
  @override
  final String name;
  @override
  final String? barcode;
  @override
  @_DoubleConverter()
  final double price;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double costPrice;
  @override
  @_IntConverter()
  final int stock;
  @override
  @JsonKey()
  @_IntConverter()
  final int minStock;
  @override
  @JsonKey()
  final String unit;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final CategoryPosModel? category;

  @override
  String toString() {
    return 'ProductPosModel(id: $id, sku: $sku, name: $name, barcode: $barcode, price: $price, costPrice: $costPrice, stock: $stock, minStock: $minStock, unit: $unit, isActive: $isActive, category: $category)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductPosModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.sku, sku) || other.sku == sku) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.barcode, barcode) || other.barcode == barcode) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.costPrice, costPrice) ||
                other.costPrice == costPrice) &&
            (identical(other.stock, stock) || other.stock == stock) &&
            (identical(other.minStock, minStock) ||
                other.minStock == minStock) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.category, category) ||
                other.category == category));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, sku, name, barcode, price,
      costPrice, stock, minStock, unit, isActive, category);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductPosModelImplCopyWith<_$ProductPosModelImpl> get copyWith =>
      __$$ProductPosModelImplCopyWithImpl<_$ProductPosModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductPosModelImplToJson(
      this,
    );
  }
}

abstract class _ProductPosModel implements ProductPosModel {
  const factory _ProductPosModel(
      {required final String id,
      required final String sku,
      required final String name,
      final String? barcode,
      @_DoubleConverter() required final double price,
      @_DoubleConverter() final double costPrice,
      @_IntConverter() required final int stock,
      @_IntConverter() final int minStock,
      final String unit,
      final bool isActive,
      final CategoryPosModel? category}) = _$ProductPosModelImpl;

  factory _ProductPosModel.fromJson(Map<String, dynamic> json) =
      _$ProductPosModelImpl.fromJson;

  @override
  String get id;
  @override
  String get sku;
  @override
  String get name;
  @override
  String? get barcode;
  @override
  @_DoubleConverter()
  double get price;
  @override
  @_DoubleConverter()
  double get costPrice;
  @override
  @_IntConverter()
  int get stock;
  @override
  @_IntConverter()
  int get minStock;
  @override
  String get unit;
  @override
  bool get isActive;
  @override
  CategoryPosModel? get category;
  @override
  @JsonKey(ignore: true)
  _$$ProductPosModelImplCopyWith<_$ProductPosModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CategoryPosModel _$CategoryPosModelFromJson(Map<String, dynamic> json) {
  return _CategoryPosModel.fromJson(json);
}

/// @nodoc
mixin _$CategoryPosModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CategoryPosModelCopyWith<CategoryPosModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryPosModelCopyWith<$Res> {
  factory $CategoryPosModelCopyWith(
          CategoryPosModel value, $Res Function(CategoryPosModel) then) =
      _$CategoryPosModelCopyWithImpl<$Res, CategoryPosModel>;
  @useResult
  $Res call({String id, String name, String? color, String? icon});
}

/// @nodoc
class _$CategoryPosModelCopyWithImpl<$Res, $Val extends CategoryPosModel>
    implements $CategoryPosModelCopyWith<$Res> {
  _$CategoryPosModelCopyWithImpl(this._value, this._then);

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
abstract class _$$CategoryPosModelImplCopyWith<$Res>
    implements $CategoryPosModelCopyWith<$Res> {
  factory _$$CategoryPosModelImplCopyWith(_$CategoryPosModelImpl value,
          $Res Function(_$CategoryPosModelImpl) then) =
      __$$CategoryPosModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, String? color, String? icon});
}

/// @nodoc
class __$$CategoryPosModelImplCopyWithImpl<$Res>
    extends _$CategoryPosModelCopyWithImpl<$Res, _$CategoryPosModelImpl>
    implements _$$CategoryPosModelImplCopyWith<$Res> {
  __$$CategoryPosModelImplCopyWithImpl(_$CategoryPosModelImpl _value,
      $Res Function(_$CategoryPosModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? color = freezed,
    Object? icon = freezed,
  }) {
    return _then(_$CategoryPosModelImpl(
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
class _$CategoryPosModelImpl implements _CategoryPosModel {
  const _$CategoryPosModelImpl(
      {required this.id, required this.name, this.color, this.icon});

  factory _$CategoryPosModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryPosModelImplFromJson(json);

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
    return 'CategoryPosModel(id: $id, name: $name, color: $color, icon: $icon)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryPosModelImpl &&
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
  _$$CategoryPosModelImplCopyWith<_$CategoryPosModelImpl> get copyWith =>
      __$$CategoryPosModelImplCopyWithImpl<_$CategoryPosModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryPosModelImplToJson(
      this,
    );
  }
}

abstract class _CategoryPosModel implements CategoryPosModel {
  const factory _CategoryPosModel(
      {required final String id,
      required final String name,
      final String? color,
      final String? icon}) = _$CategoryPosModelImpl;

  factory _CategoryPosModel.fromJson(Map<String, dynamic> json) =
      _$CategoryPosModelImpl.fromJson;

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
  _$$CategoryPosModelImplCopyWith<_$CategoryPosModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PaginatedProductsModel _$PaginatedProductsModelFromJson(
    Map<String, dynamic> json) {
  return _PaginatedProductsModel.fromJson(json);
}

/// @nodoc
mixin _$PaginatedProductsModel {
  List<ProductPosModel> get data => throw _privateConstructorUsedError;
  MetaModel get meta => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PaginatedProductsModelCopyWith<PaginatedProductsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaginatedProductsModelCopyWith<$Res> {
  factory $PaginatedProductsModelCopyWith(PaginatedProductsModel value,
          $Res Function(PaginatedProductsModel) then) =
      _$PaginatedProductsModelCopyWithImpl<$Res, PaginatedProductsModel>;
  @useResult
  $Res call({List<ProductPosModel> data, MetaModel meta});

  $MetaModelCopyWith<$Res> get meta;
}

/// @nodoc
class _$PaginatedProductsModelCopyWithImpl<$Res,
        $Val extends PaginatedProductsModel>
    implements $PaginatedProductsModelCopyWith<$Res> {
  _$PaginatedProductsModelCopyWithImpl(this._value, this._then);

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
              as List<ProductPosModel>,
      meta: null == meta
          ? _value.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as MetaModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MetaModelCopyWith<$Res> get meta {
    return $MetaModelCopyWith<$Res>(_value.meta, (value) {
      return _then(_value.copyWith(meta: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PaginatedProductsModelImplCopyWith<$Res>
    implements $PaginatedProductsModelCopyWith<$Res> {
  factory _$$PaginatedProductsModelImplCopyWith(
          _$PaginatedProductsModelImpl value,
          $Res Function(_$PaginatedProductsModelImpl) then) =
      __$$PaginatedProductsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ProductPosModel> data, MetaModel meta});

  @override
  $MetaModelCopyWith<$Res> get meta;
}

/// @nodoc
class __$$PaginatedProductsModelImplCopyWithImpl<$Res>
    extends _$PaginatedProductsModelCopyWithImpl<$Res,
        _$PaginatedProductsModelImpl>
    implements _$$PaginatedProductsModelImplCopyWith<$Res> {
  __$$PaginatedProductsModelImplCopyWithImpl(
      _$PaginatedProductsModelImpl _value,
      $Res Function(_$PaginatedProductsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? meta = null,
  }) {
    return _then(_$PaginatedProductsModelImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<ProductPosModel>,
      meta: null == meta
          ? _value.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as MetaModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaginatedProductsModelImpl implements _PaginatedProductsModel {
  const _$PaginatedProductsModelImpl(
      {required final List<ProductPosModel> data, required this.meta})
      : _data = data;

  factory _$PaginatedProductsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaginatedProductsModelImplFromJson(json);

  final List<ProductPosModel> _data;
  @override
  List<ProductPosModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final MetaModel meta;

  @override
  String toString() {
    return 'PaginatedProductsModel(data: $data, meta: $meta)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaginatedProductsModelImpl &&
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
  _$$PaginatedProductsModelImplCopyWith<_$PaginatedProductsModelImpl>
      get copyWith => __$$PaginatedProductsModelImplCopyWithImpl<
          _$PaginatedProductsModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaginatedProductsModelImplToJson(
      this,
    );
  }
}

abstract class _PaginatedProductsModel implements PaginatedProductsModel {
  const factory _PaginatedProductsModel(
      {required final List<ProductPosModel> data,
      required final MetaModel meta}) = _$PaginatedProductsModelImpl;

  factory _PaginatedProductsModel.fromJson(Map<String, dynamic> json) =
      _$PaginatedProductsModelImpl.fromJson;

  @override
  List<ProductPosModel> get data;
  @override
  MetaModel get meta;
  @override
  @JsonKey(ignore: true)
  _$$PaginatedProductsModelImplCopyWith<_$PaginatedProductsModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

MetaModel _$MetaModelFromJson(Map<String, dynamic> json) {
  return _MetaModel.fromJson(json);
}

/// @nodoc
mixin _$MetaModel {
  int get total => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get limit => throw _privateConstructorUsedError;
  int get totalPages => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MetaModelCopyWith<MetaModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MetaModelCopyWith<$Res> {
  factory $MetaModelCopyWith(MetaModel value, $Res Function(MetaModel) then) =
      _$MetaModelCopyWithImpl<$Res, MetaModel>;
  @useResult
  $Res call({int total, int page, int limit, int totalPages});
}

/// @nodoc
class _$MetaModelCopyWithImpl<$Res, $Val extends MetaModel>
    implements $MetaModelCopyWith<$Res> {
  _$MetaModelCopyWithImpl(this._value, this._then);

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
abstract class _$$MetaModelImplCopyWith<$Res>
    implements $MetaModelCopyWith<$Res> {
  factory _$$MetaModelImplCopyWith(
          _$MetaModelImpl value, $Res Function(_$MetaModelImpl) then) =
      __$$MetaModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int total, int page, int limit, int totalPages});
}

/// @nodoc
class __$$MetaModelImplCopyWithImpl<$Res>
    extends _$MetaModelCopyWithImpl<$Res, _$MetaModelImpl>
    implements _$$MetaModelImplCopyWith<$Res> {
  __$$MetaModelImplCopyWithImpl(
      _$MetaModelImpl _value, $Res Function(_$MetaModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? total = null,
    Object? page = null,
    Object? limit = null,
    Object? totalPages = null,
  }) {
    return _then(_$MetaModelImpl(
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
class _$MetaModelImpl implements _MetaModel {
  const _$MetaModelImpl(
      {required this.total,
      required this.page,
      required this.limit,
      required this.totalPages});

  factory _$MetaModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MetaModelImplFromJson(json);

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
    return 'MetaModel(total: $total, page: $page, limit: $limit, totalPages: $totalPages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MetaModelImpl &&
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
  _$$MetaModelImplCopyWith<_$MetaModelImpl> get copyWith =>
      __$$MetaModelImplCopyWithImpl<_$MetaModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MetaModelImplToJson(
      this,
    );
  }
}

abstract class _MetaModel implements MetaModel {
  const factory _MetaModel(
      {required final int total,
      required final int page,
      required final int limit,
      required final int totalPages}) = _$MetaModelImpl;

  factory _MetaModel.fromJson(Map<String, dynamic> json) =
      _$MetaModelImpl.fromJson;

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
  _$$MetaModelImplCopyWith<_$MetaModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
