// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PaymentBreakdownModel _$PaymentBreakdownModelFromJson(
    Map<String, dynamic> json) {
  return _PaymentBreakdownModel.fromJson(json);
}

/// @nodoc
mixin _$PaymentBreakdownModel {
  String get method => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get total => throw _privateConstructorUsedError;
  @_IntConverter()
  int get count => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PaymentBreakdownModelCopyWith<PaymentBreakdownModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentBreakdownModelCopyWith<$Res> {
  factory $PaymentBreakdownModelCopyWith(PaymentBreakdownModel value,
          $Res Function(PaymentBreakdownModel) then) =
      _$PaymentBreakdownModelCopyWithImpl<$Res, PaymentBreakdownModel>;
  @useResult
  $Res call(
      {String method,
      @_DoubleConverter() double total,
      @_IntConverter() int count});
}

/// @nodoc
class _$PaymentBreakdownModelCopyWithImpl<$Res,
        $Val extends PaymentBreakdownModel>
    implements $PaymentBreakdownModelCopyWith<$Res> {
  _$PaymentBreakdownModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? method = null,
    Object? total = null,
    Object? count = null,
  }) {
    return _then(_value.copyWith(
      method: null == method
          ? _value.method
          : method // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as double,
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaymentBreakdownModelImplCopyWith<$Res>
    implements $PaymentBreakdownModelCopyWith<$Res> {
  factory _$$PaymentBreakdownModelImplCopyWith(
          _$PaymentBreakdownModelImpl value,
          $Res Function(_$PaymentBreakdownModelImpl) then) =
      __$$PaymentBreakdownModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String method,
      @_DoubleConverter() double total,
      @_IntConverter() int count});
}

/// @nodoc
class __$$PaymentBreakdownModelImplCopyWithImpl<$Res>
    extends _$PaymentBreakdownModelCopyWithImpl<$Res,
        _$PaymentBreakdownModelImpl>
    implements _$$PaymentBreakdownModelImplCopyWith<$Res> {
  __$$PaymentBreakdownModelImplCopyWithImpl(_$PaymentBreakdownModelImpl _value,
      $Res Function(_$PaymentBreakdownModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? method = null,
    Object? total = null,
    Object? count = null,
  }) {
    return _then(_$PaymentBreakdownModelImpl(
      method: null == method
          ? _value.method
          : method // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as double,
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentBreakdownModelImpl implements _PaymentBreakdownModel {
  const _$PaymentBreakdownModelImpl(
      {this.method = '',
      @_DoubleConverter() this.total = 0,
      @_IntConverter() this.count = 0});

  factory _$PaymentBreakdownModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentBreakdownModelImplFromJson(json);

  @override
  @JsonKey()
  final String method;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double total;
  @override
  @JsonKey()
  @_IntConverter()
  final int count;

  @override
  String toString() {
    return 'PaymentBreakdownModel(method: $method, total: $total, count: $count)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentBreakdownModelImpl &&
            (identical(other.method, method) || other.method == method) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, method, total, count);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentBreakdownModelImplCopyWith<_$PaymentBreakdownModelImpl>
      get copyWith => __$$PaymentBreakdownModelImplCopyWithImpl<
          _$PaymentBreakdownModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentBreakdownModelImplToJson(
      this,
    );
  }
}

abstract class _PaymentBreakdownModel implements PaymentBreakdownModel {
  const factory _PaymentBreakdownModel(
      {final String method,
      @_DoubleConverter() final double total,
      @_IntConverter() final int count}) = _$PaymentBreakdownModelImpl;

  factory _PaymentBreakdownModel.fromJson(Map<String, dynamic> json) =
      _$PaymentBreakdownModelImpl.fromJson;

  @override
  String get method;
  @override
  @_DoubleConverter()
  double get total;
  @override
  @_IntConverter()
  int get count;
  @override
  @JsonKey(ignore: true)
  _$$PaymentBreakdownModelImplCopyWith<_$PaymentBreakdownModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ProductCategoryModel _$ProductCategoryModelFromJson(Map<String, dynamic> json) {
  return _ProductCategoryModel.fromJson(json);
}

/// @nodoc
mixin _$ProductCategoryModel {
  String? get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductCategoryModelCopyWith<ProductCategoryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductCategoryModelCopyWith<$Res> {
  factory $ProductCategoryModelCopyWith(ProductCategoryModel value,
          $Res Function(ProductCategoryModel) then) =
      _$ProductCategoryModelCopyWithImpl<$Res, ProductCategoryModel>;
  @useResult
  $Res call({String? id, String? name, String? color});
}

/// @nodoc
class _$ProductCategoryModelCopyWithImpl<$Res,
        $Val extends ProductCategoryModel>
    implements $ProductCategoryModelCopyWith<$Res> {
  _$ProductCategoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? color = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductCategoryModelImplCopyWith<$Res>
    implements $ProductCategoryModelCopyWith<$Res> {
  factory _$$ProductCategoryModelImplCopyWith(_$ProductCategoryModelImpl value,
          $Res Function(_$ProductCategoryModelImpl) then) =
      __$$ProductCategoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? id, String? name, String? color});
}

/// @nodoc
class __$$ProductCategoryModelImplCopyWithImpl<$Res>
    extends _$ProductCategoryModelCopyWithImpl<$Res, _$ProductCategoryModelImpl>
    implements _$$ProductCategoryModelImplCopyWith<$Res> {
  __$$ProductCategoryModelImplCopyWithImpl(_$ProductCategoryModelImpl _value,
      $Res Function(_$ProductCategoryModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? color = freezed,
  }) {
    return _then(_$ProductCategoryModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductCategoryModelImpl implements _ProductCategoryModel {
  const _$ProductCategoryModelImpl({this.id, this.name, this.color});

  factory _$ProductCategoryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductCategoryModelImplFromJson(json);

  @override
  final String? id;
  @override
  final String? name;
  @override
  final String? color;

  @override
  String toString() {
    return 'ProductCategoryModel(id: $id, name: $name, color: $color)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductCategoryModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.color, color) || other.color == color));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, color);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductCategoryModelImplCopyWith<_$ProductCategoryModelImpl>
      get copyWith =>
          __$$ProductCategoryModelImplCopyWithImpl<_$ProductCategoryModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductCategoryModelImplToJson(
      this,
    );
  }
}

abstract class _ProductCategoryModel implements ProductCategoryModel {
  const factory _ProductCategoryModel(
      {final String? id,
      final String? name,
      final String? color}) = _$ProductCategoryModelImpl;

  factory _ProductCategoryModel.fromJson(Map<String, dynamic> json) =
      _$ProductCategoryModelImpl.fromJson;

  @override
  String? get id;
  @override
  String? get name;
  @override
  String? get color;
  @override
  @JsonKey(ignore: true)
  _$$ProductCategoryModelImplCopyWith<_$ProductCategoryModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

BestSellingProductModel _$BestSellingProductModelFromJson(
    Map<String, dynamic> json) {
  return _BestSellingProductModel.fromJson(json);
}

/// @nodoc
mixin _$BestSellingProductModel {
  @_IntConverter()
  int get rank => throw _privateConstructorUsedError;
  String get productId => throw _privateConstructorUsedError;
  String get productName => throw _privateConstructorUsedError;
  String? get productSku => throw _privateConstructorUsedError;
  ProductCategoryModel? get category => throw _privateConstructorUsedError;
  @_IntConverter()
  int get currentStock => throw _privateConstructorUsedError;
  @_IntConverter()
  int get totalQtySold => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get totalRevenue => throw _privateConstructorUsedError;
  @_IntConverter()
  int get totalTransactions => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BestSellingProductModelCopyWith<BestSellingProductModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BestSellingProductModelCopyWith<$Res> {
  factory $BestSellingProductModelCopyWith(BestSellingProductModel value,
          $Res Function(BestSellingProductModel) then) =
      _$BestSellingProductModelCopyWithImpl<$Res, BestSellingProductModel>;
  @useResult
  $Res call(
      {@_IntConverter() int rank,
      String productId,
      String productName,
      String? productSku,
      ProductCategoryModel? category,
      @_IntConverter() int currentStock,
      @_IntConverter() int totalQtySold,
      @_DoubleConverter() double totalRevenue,
      @_IntConverter() int totalTransactions});

  $ProductCategoryModelCopyWith<$Res>? get category;
}

/// @nodoc
class _$BestSellingProductModelCopyWithImpl<$Res,
        $Val extends BestSellingProductModel>
    implements $BestSellingProductModelCopyWith<$Res> {
  _$BestSellingProductModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rank = null,
    Object? productId = null,
    Object? productName = null,
    Object? productSku = freezed,
    Object? category = freezed,
    Object? currentStock = null,
    Object? totalQtySold = null,
    Object? totalRevenue = null,
    Object? totalTransactions = null,
  }) {
    return _then(_value.copyWith(
      rank: null == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      productName: null == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      productSku: freezed == productSku
          ? _value.productSku
          : productSku // ignore: cast_nullable_to_non_nullable
              as String?,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as ProductCategoryModel?,
      currentStock: null == currentStock
          ? _value.currentStock
          : currentStock // ignore: cast_nullable_to_non_nullable
              as int,
      totalQtySold: null == totalQtySold
          ? _value.totalQtySold
          : totalQtySold // ignore: cast_nullable_to_non_nullable
              as int,
      totalRevenue: null == totalRevenue
          ? _value.totalRevenue
          : totalRevenue // ignore: cast_nullable_to_non_nullable
              as double,
      totalTransactions: null == totalTransactions
          ? _value.totalTransactions
          : totalTransactions // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ProductCategoryModelCopyWith<$Res>? get category {
    if (_value.category == null) {
      return null;
    }

    return $ProductCategoryModelCopyWith<$Res>(_value.category!, (value) {
      return _then(_value.copyWith(category: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BestSellingProductModelImplCopyWith<$Res>
    implements $BestSellingProductModelCopyWith<$Res> {
  factory _$$BestSellingProductModelImplCopyWith(
          _$BestSellingProductModelImpl value,
          $Res Function(_$BestSellingProductModelImpl) then) =
      __$$BestSellingProductModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@_IntConverter() int rank,
      String productId,
      String productName,
      String? productSku,
      ProductCategoryModel? category,
      @_IntConverter() int currentStock,
      @_IntConverter() int totalQtySold,
      @_DoubleConverter() double totalRevenue,
      @_IntConverter() int totalTransactions});

  @override
  $ProductCategoryModelCopyWith<$Res>? get category;
}

/// @nodoc
class __$$BestSellingProductModelImplCopyWithImpl<$Res>
    extends _$BestSellingProductModelCopyWithImpl<$Res,
        _$BestSellingProductModelImpl>
    implements _$$BestSellingProductModelImplCopyWith<$Res> {
  __$$BestSellingProductModelImplCopyWithImpl(
      _$BestSellingProductModelImpl _value,
      $Res Function(_$BestSellingProductModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rank = null,
    Object? productId = null,
    Object? productName = null,
    Object? productSku = freezed,
    Object? category = freezed,
    Object? currentStock = null,
    Object? totalQtySold = null,
    Object? totalRevenue = null,
    Object? totalTransactions = null,
  }) {
    return _then(_$BestSellingProductModelImpl(
      rank: null == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      productName: null == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      productSku: freezed == productSku
          ? _value.productSku
          : productSku // ignore: cast_nullable_to_non_nullable
              as String?,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as ProductCategoryModel?,
      currentStock: null == currentStock
          ? _value.currentStock
          : currentStock // ignore: cast_nullable_to_non_nullable
              as int,
      totalQtySold: null == totalQtySold
          ? _value.totalQtySold
          : totalQtySold // ignore: cast_nullable_to_non_nullable
              as int,
      totalRevenue: null == totalRevenue
          ? _value.totalRevenue
          : totalRevenue // ignore: cast_nullable_to_non_nullable
              as double,
      totalTransactions: null == totalTransactions
          ? _value.totalTransactions
          : totalTransactions // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BestSellingProductModelImpl implements _BestSellingProductModel {
  const _$BestSellingProductModelImpl(
      {@_IntConverter() this.rank = 0,
      required this.productId,
      required this.productName,
      this.productSku,
      this.category,
      @_IntConverter() this.currentStock = 0,
      @_IntConverter() this.totalQtySold = 0,
      @_DoubleConverter() this.totalRevenue = 0,
      @_IntConverter() this.totalTransactions = 0});

  factory _$BestSellingProductModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BestSellingProductModelImplFromJson(json);

  @override
  @JsonKey()
  @_IntConverter()
  final int rank;
  @override
  final String productId;
  @override
  final String productName;
  @override
  final String? productSku;
  @override
  final ProductCategoryModel? category;
  @override
  @JsonKey()
  @_IntConverter()
  final int currentStock;
  @override
  @JsonKey()
  @_IntConverter()
  final int totalQtySold;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double totalRevenue;
  @override
  @JsonKey()
  @_IntConverter()
  final int totalTransactions;

  @override
  String toString() {
    return 'BestSellingProductModel(rank: $rank, productId: $productId, productName: $productName, productSku: $productSku, category: $category, currentStock: $currentStock, totalQtySold: $totalQtySold, totalRevenue: $totalRevenue, totalTransactions: $totalTransactions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BestSellingProductModelImpl &&
            (identical(other.rank, rank) || other.rank == rank) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.productSku, productSku) ||
                other.productSku == productSku) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.currentStock, currentStock) ||
                other.currentStock == currentStock) &&
            (identical(other.totalQtySold, totalQtySold) ||
                other.totalQtySold == totalQtySold) &&
            (identical(other.totalRevenue, totalRevenue) ||
                other.totalRevenue == totalRevenue) &&
            (identical(other.totalTransactions, totalTransactions) ||
                other.totalTransactions == totalTransactions));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      rank,
      productId,
      productName,
      productSku,
      category,
      currentStock,
      totalQtySold,
      totalRevenue,
      totalTransactions);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BestSellingProductModelImplCopyWith<_$BestSellingProductModelImpl>
      get copyWith => __$$BestSellingProductModelImplCopyWithImpl<
          _$BestSellingProductModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BestSellingProductModelImplToJson(
      this,
    );
  }
}

abstract class _BestSellingProductModel implements BestSellingProductModel {
  const factory _BestSellingProductModel(
          {@_IntConverter() final int rank,
          required final String productId,
          required final String productName,
          final String? productSku,
          final ProductCategoryModel? category,
          @_IntConverter() final int currentStock,
          @_IntConverter() final int totalQtySold,
          @_DoubleConverter() final double totalRevenue,
          @_IntConverter() final int totalTransactions}) =
      _$BestSellingProductModelImpl;

  factory _BestSellingProductModel.fromJson(Map<String, dynamic> json) =
      _$BestSellingProductModelImpl.fromJson;

  @override
  @_IntConverter()
  int get rank;
  @override
  String get productId;
  @override
  String get productName;
  @override
  String? get productSku;
  @override
  ProductCategoryModel? get category;
  @override
  @_IntConverter()
  int get currentStock;
  @override
  @_IntConverter()
  int get totalQtySold;
  @override
  @_DoubleConverter()
  double get totalRevenue;
  @override
  @_IntConverter()
  int get totalTransactions;
  @override
  @JsonKey(ignore: true)
  _$$BestSellingProductModelImplCopyWith<_$BestSellingProductModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

TopProductModel _$TopProductModelFromJson(Map<String, dynamic> json) {
  return _TopProductModel.fromJson(json);
}

/// @nodoc
mixin _$TopProductModel {
  String get productId => throw _privateConstructorUsedError;
  String get productName => throw _privateConstructorUsedError;
  String? get productSku => throw _privateConstructorUsedError;
  @_IntConverter()
  int get totalQty => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get totalRevenue => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TopProductModelCopyWith<TopProductModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TopProductModelCopyWith<$Res> {
  factory $TopProductModelCopyWith(
          TopProductModel value, $Res Function(TopProductModel) then) =
      _$TopProductModelCopyWithImpl<$Res, TopProductModel>;
  @useResult
  $Res call(
      {String productId,
      String productName,
      String? productSku,
      @_IntConverter() int totalQty,
      @_DoubleConverter() double totalRevenue});
}

/// @nodoc
class _$TopProductModelCopyWithImpl<$Res, $Val extends TopProductModel>
    implements $TopProductModelCopyWith<$Res> {
  _$TopProductModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? productName = null,
    Object? productSku = freezed,
    Object? totalQty = null,
    Object? totalRevenue = null,
  }) {
    return _then(_value.copyWith(
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      productName: null == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      productSku: freezed == productSku
          ? _value.productSku
          : productSku // ignore: cast_nullable_to_non_nullable
              as String?,
      totalQty: null == totalQty
          ? _value.totalQty
          : totalQty // ignore: cast_nullable_to_non_nullable
              as int,
      totalRevenue: null == totalRevenue
          ? _value.totalRevenue
          : totalRevenue // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TopProductModelImplCopyWith<$Res>
    implements $TopProductModelCopyWith<$Res> {
  factory _$$TopProductModelImplCopyWith(_$TopProductModelImpl value,
          $Res Function(_$TopProductModelImpl) then) =
      __$$TopProductModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String productId,
      String productName,
      String? productSku,
      @_IntConverter() int totalQty,
      @_DoubleConverter() double totalRevenue});
}

/// @nodoc
class __$$TopProductModelImplCopyWithImpl<$Res>
    extends _$TopProductModelCopyWithImpl<$Res, _$TopProductModelImpl>
    implements _$$TopProductModelImplCopyWith<$Res> {
  __$$TopProductModelImplCopyWithImpl(
      _$TopProductModelImpl _value, $Res Function(_$TopProductModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? productName = null,
    Object? productSku = freezed,
    Object? totalQty = null,
    Object? totalRevenue = null,
  }) {
    return _then(_$TopProductModelImpl(
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      productName: null == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      productSku: freezed == productSku
          ? _value.productSku
          : productSku // ignore: cast_nullable_to_non_nullable
              as String?,
      totalQty: null == totalQty
          ? _value.totalQty
          : totalQty // ignore: cast_nullable_to_non_nullable
              as int,
      totalRevenue: null == totalRevenue
          ? _value.totalRevenue
          : totalRevenue // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TopProductModelImpl implements _TopProductModel {
  const _$TopProductModelImpl(
      {required this.productId,
      required this.productName,
      this.productSku,
      @_IntConverter() this.totalQty = 0,
      @_DoubleConverter() this.totalRevenue = 0});

  factory _$TopProductModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TopProductModelImplFromJson(json);

  @override
  final String productId;
  @override
  final String productName;
  @override
  final String? productSku;
  @override
  @JsonKey()
  @_IntConverter()
  final int totalQty;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double totalRevenue;

  @override
  String toString() {
    return 'TopProductModel(productId: $productId, productName: $productName, productSku: $productSku, totalQty: $totalQty, totalRevenue: $totalRevenue)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TopProductModelImpl &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.productSku, productSku) ||
                other.productSku == productSku) &&
            (identical(other.totalQty, totalQty) ||
                other.totalQty == totalQty) &&
            (identical(other.totalRevenue, totalRevenue) ||
                other.totalRevenue == totalRevenue));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, productId, productName, productSku, totalQty, totalRevenue);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TopProductModelImplCopyWith<_$TopProductModelImpl> get copyWith =>
      __$$TopProductModelImplCopyWithImpl<_$TopProductModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TopProductModelImplToJson(
      this,
    );
  }
}

abstract class _TopProductModel implements TopProductModel {
  const factory _TopProductModel(
      {required final String productId,
      required final String productName,
      final String? productSku,
      @_IntConverter() final int totalQty,
      @_DoubleConverter() final double totalRevenue}) = _$TopProductModelImpl;

  factory _TopProductModel.fromJson(Map<String, dynamic> json) =
      _$TopProductModelImpl.fromJson;

  @override
  String get productId;
  @override
  String get productName;
  @override
  String? get productSku;
  @override
  @_IntConverter()
  int get totalQty;
  @override
  @_DoubleConverter()
  double get totalRevenue;
  @override
  @JsonKey(ignore: true)
  _$$TopProductModelImplCopyWith<_$TopProductModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DailyReportSummaryModel _$DailyReportSummaryModelFromJson(
    Map<String, dynamic> json) {
  return _DailyReportSummaryModel.fromJson(json);
}

/// @nodoc
mixin _$DailyReportSummaryModel {
  @_IntConverter()
  int get totalTransactions => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get totalRevenue => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get totalDiscount => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get totalTax => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get averageTransaction => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get maxTransaction => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get minTransaction => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DailyReportSummaryModelCopyWith<DailyReportSummaryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DailyReportSummaryModelCopyWith<$Res> {
  factory $DailyReportSummaryModelCopyWith(DailyReportSummaryModel value,
          $Res Function(DailyReportSummaryModel) then) =
      _$DailyReportSummaryModelCopyWithImpl<$Res, DailyReportSummaryModel>;
  @useResult
  $Res call(
      {@_IntConverter() int totalTransactions,
      @_DoubleConverter() double totalRevenue,
      @_DoubleConverter() double totalDiscount,
      @_DoubleConverter() double totalTax,
      @_DoubleConverter() double averageTransaction,
      @_DoubleConverter() double maxTransaction,
      @_DoubleConverter() double minTransaction});
}

/// @nodoc
class _$DailyReportSummaryModelCopyWithImpl<$Res,
        $Val extends DailyReportSummaryModel>
    implements $DailyReportSummaryModelCopyWith<$Res> {
  _$DailyReportSummaryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalTransactions = null,
    Object? totalRevenue = null,
    Object? totalDiscount = null,
    Object? totalTax = null,
    Object? averageTransaction = null,
    Object? maxTransaction = null,
    Object? minTransaction = null,
  }) {
    return _then(_value.copyWith(
      totalTransactions: null == totalTransactions
          ? _value.totalTransactions
          : totalTransactions // ignore: cast_nullable_to_non_nullable
              as int,
      totalRevenue: null == totalRevenue
          ? _value.totalRevenue
          : totalRevenue // ignore: cast_nullable_to_non_nullable
              as double,
      totalDiscount: null == totalDiscount
          ? _value.totalDiscount
          : totalDiscount // ignore: cast_nullable_to_non_nullable
              as double,
      totalTax: null == totalTax
          ? _value.totalTax
          : totalTax // ignore: cast_nullable_to_non_nullable
              as double,
      averageTransaction: null == averageTransaction
          ? _value.averageTransaction
          : averageTransaction // ignore: cast_nullable_to_non_nullable
              as double,
      maxTransaction: null == maxTransaction
          ? _value.maxTransaction
          : maxTransaction // ignore: cast_nullable_to_non_nullable
              as double,
      minTransaction: null == minTransaction
          ? _value.minTransaction
          : minTransaction // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DailyReportSummaryModelImplCopyWith<$Res>
    implements $DailyReportSummaryModelCopyWith<$Res> {
  factory _$$DailyReportSummaryModelImplCopyWith(
          _$DailyReportSummaryModelImpl value,
          $Res Function(_$DailyReportSummaryModelImpl) then) =
      __$$DailyReportSummaryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@_IntConverter() int totalTransactions,
      @_DoubleConverter() double totalRevenue,
      @_DoubleConverter() double totalDiscount,
      @_DoubleConverter() double totalTax,
      @_DoubleConverter() double averageTransaction,
      @_DoubleConverter() double maxTransaction,
      @_DoubleConverter() double minTransaction});
}

/// @nodoc
class __$$DailyReportSummaryModelImplCopyWithImpl<$Res>
    extends _$DailyReportSummaryModelCopyWithImpl<$Res,
        _$DailyReportSummaryModelImpl>
    implements _$$DailyReportSummaryModelImplCopyWith<$Res> {
  __$$DailyReportSummaryModelImplCopyWithImpl(
      _$DailyReportSummaryModelImpl _value,
      $Res Function(_$DailyReportSummaryModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalTransactions = null,
    Object? totalRevenue = null,
    Object? totalDiscount = null,
    Object? totalTax = null,
    Object? averageTransaction = null,
    Object? maxTransaction = null,
    Object? minTransaction = null,
  }) {
    return _then(_$DailyReportSummaryModelImpl(
      totalTransactions: null == totalTransactions
          ? _value.totalTransactions
          : totalTransactions // ignore: cast_nullable_to_non_nullable
              as int,
      totalRevenue: null == totalRevenue
          ? _value.totalRevenue
          : totalRevenue // ignore: cast_nullable_to_non_nullable
              as double,
      totalDiscount: null == totalDiscount
          ? _value.totalDiscount
          : totalDiscount // ignore: cast_nullable_to_non_nullable
              as double,
      totalTax: null == totalTax
          ? _value.totalTax
          : totalTax // ignore: cast_nullable_to_non_nullable
              as double,
      averageTransaction: null == averageTransaction
          ? _value.averageTransaction
          : averageTransaction // ignore: cast_nullable_to_non_nullable
              as double,
      maxTransaction: null == maxTransaction
          ? _value.maxTransaction
          : maxTransaction // ignore: cast_nullable_to_non_nullable
              as double,
      minTransaction: null == minTransaction
          ? _value.minTransaction
          : minTransaction // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DailyReportSummaryModelImpl implements _DailyReportSummaryModel {
  const _$DailyReportSummaryModelImpl(
      {@_IntConverter() this.totalTransactions = 0,
      @_DoubleConverter() this.totalRevenue = 0,
      @_DoubleConverter() this.totalDiscount = 0,
      @_DoubleConverter() this.totalTax = 0,
      @_DoubleConverter() this.averageTransaction = 0,
      @_DoubleConverter() this.maxTransaction = 0,
      @_DoubleConverter() this.minTransaction = 0});

  factory _$DailyReportSummaryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DailyReportSummaryModelImplFromJson(json);

  @override
  @JsonKey()
  @_IntConverter()
  final int totalTransactions;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double totalRevenue;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double totalDiscount;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double totalTax;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double averageTransaction;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double maxTransaction;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double minTransaction;

  @override
  String toString() {
    return 'DailyReportSummaryModel(totalTransactions: $totalTransactions, totalRevenue: $totalRevenue, totalDiscount: $totalDiscount, totalTax: $totalTax, averageTransaction: $averageTransaction, maxTransaction: $maxTransaction, minTransaction: $minTransaction)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DailyReportSummaryModelImpl &&
            (identical(other.totalTransactions, totalTransactions) ||
                other.totalTransactions == totalTransactions) &&
            (identical(other.totalRevenue, totalRevenue) ||
                other.totalRevenue == totalRevenue) &&
            (identical(other.totalDiscount, totalDiscount) ||
                other.totalDiscount == totalDiscount) &&
            (identical(other.totalTax, totalTax) ||
                other.totalTax == totalTax) &&
            (identical(other.averageTransaction, averageTransaction) ||
                other.averageTransaction == averageTransaction) &&
            (identical(other.maxTransaction, maxTransaction) ||
                other.maxTransaction == maxTransaction) &&
            (identical(other.minTransaction, minTransaction) ||
                other.minTransaction == minTransaction));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalTransactions,
      totalRevenue,
      totalDiscount,
      totalTax,
      averageTransaction,
      maxTransaction,
      minTransaction);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DailyReportSummaryModelImplCopyWith<_$DailyReportSummaryModelImpl>
      get copyWith => __$$DailyReportSummaryModelImplCopyWithImpl<
          _$DailyReportSummaryModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DailyReportSummaryModelImplToJson(
      this,
    );
  }
}

abstract class _DailyReportSummaryModel implements DailyReportSummaryModel {
  const factory _DailyReportSummaryModel(
          {@_IntConverter() final int totalTransactions,
          @_DoubleConverter() final double totalRevenue,
          @_DoubleConverter() final double totalDiscount,
          @_DoubleConverter() final double totalTax,
          @_DoubleConverter() final double averageTransaction,
          @_DoubleConverter() final double maxTransaction,
          @_DoubleConverter() final double minTransaction}) =
      _$DailyReportSummaryModelImpl;

  factory _DailyReportSummaryModel.fromJson(Map<String, dynamic> json) =
      _$DailyReportSummaryModelImpl.fromJson;

  @override
  @_IntConverter()
  int get totalTransactions;
  @override
  @_DoubleConverter()
  double get totalRevenue;
  @override
  @_DoubleConverter()
  double get totalDiscount;
  @override
  @_DoubleConverter()
  double get totalTax;
  @override
  @_DoubleConverter()
  double get averageTransaction;
  @override
  @_DoubleConverter()
  double get maxTransaction;
  @override
  @_DoubleConverter()
  double get minTransaction;
  @override
  @JsonKey(ignore: true)
  _$$DailyReportSummaryModelImplCopyWith<_$DailyReportSummaryModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

DailyReportModel _$DailyReportModelFromJson(Map<String, dynamic> json) {
  return _DailyReportModel.fromJson(json);
}

/// @nodoc
mixin _$DailyReportModel {
  DateTime get date => throw _privateConstructorUsedError;
  DailyReportSummaryModel get summary => throw _privateConstructorUsedError;
  List<PaymentBreakdownModel> get paymentBreakdown =>
      throw _privateConstructorUsedError;
  List<TopProductModel> get topProducts => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DailyReportModelCopyWith<DailyReportModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DailyReportModelCopyWith<$Res> {
  factory $DailyReportModelCopyWith(
          DailyReportModel value, $Res Function(DailyReportModel) then) =
      _$DailyReportModelCopyWithImpl<$Res, DailyReportModel>;
  @useResult
  $Res call(
      {DateTime date,
      DailyReportSummaryModel summary,
      List<PaymentBreakdownModel> paymentBreakdown,
      List<TopProductModel> topProducts});

  $DailyReportSummaryModelCopyWith<$Res> get summary;
}

/// @nodoc
class _$DailyReportModelCopyWithImpl<$Res, $Val extends DailyReportModel>
    implements $DailyReportModelCopyWith<$Res> {
  _$DailyReportModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? summary = null,
    Object? paymentBreakdown = null,
    Object? topProducts = null,
  }) {
    return _then(_value.copyWith(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as DailyReportSummaryModel,
      paymentBreakdown: null == paymentBreakdown
          ? _value.paymentBreakdown
          : paymentBreakdown // ignore: cast_nullable_to_non_nullable
              as List<PaymentBreakdownModel>,
      topProducts: null == topProducts
          ? _value.topProducts
          : topProducts // ignore: cast_nullable_to_non_nullable
              as List<TopProductModel>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $DailyReportSummaryModelCopyWith<$Res> get summary {
    return $DailyReportSummaryModelCopyWith<$Res>(_value.summary, (value) {
      return _then(_value.copyWith(summary: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DailyReportModelImplCopyWith<$Res>
    implements $DailyReportModelCopyWith<$Res> {
  factory _$$DailyReportModelImplCopyWith(_$DailyReportModelImpl value,
          $Res Function(_$DailyReportModelImpl) then) =
      __$$DailyReportModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DateTime date,
      DailyReportSummaryModel summary,
      List<PaymentBreakdownModel> paymentBreakdown,
      List<TopProductModel> topProducts});

  @override
  $DailyReportSummaryModelCopyWith<$Res> get summary;
}

/// @nodoc
class __$$DailyReportModelImplCopyWithImpl<$Res>
    extends _$DailyReportModelCopyWithImpl<$Res, _$DailyReportModelImpl>
    implements _$$DailyReportModelImplCopyWith<$Res> {
  __$$DailyReportModelImplCopyWithImpl(_$DailyReportModelImpl _value,
      $Res Function(_$DailyReportModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? summary = null,
    Object? paymentBreakdown = null,
    Object? topProducts = null,
  }) {
    return _then(_$DailyReportModelImpl(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as DailyReportSummaryModel,
      paymentBreakdown: null == paymentBreakdown
          ? _value._paymentBreakdown
          : paymentBreakdown // ignore: cast_nullable_to_non_nullable
              as List<PaymentBreakdownModel>,
      topProducts: null == topProducts
          ? _value._topProducts
          : topProducts // ignore: cast_nullable_to_non_nullable
              as List<TopProductModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DailyReportModelImpl implements _DailyReportModel {
  const _$DailyReportModelImpl(
      {required this.date,
      this.summary = const DailyReportSummaryModel(),
      final List<PaymentBreakdownModel> paymentBreakdown = const [],
      final List<TopProductModel> topProducts = const []})
      : _paymentBreakdown = paymentBreakdown,
        _topProducts = topProducts;

  factory _$DailyReportModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DailyReportModelImplFromJson(json);

  @override
  final DateTime date;
  @override
  @JsonKey()
  final DailyReportSummaryModel summary;
  final List<PaymentBreakdownModel> _paymentBreakdown;
  @override
  @JsonKey()
  List<PaymentBreakdownModel> get paymentBreakdown {
    if (_paymentBreakdown is EqualUnmodifiableListView)
      return _paymentBreakdown;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_paymentBreakdown);
  }

  final List<TopProductModel> _topProducts;
  @override
  @JsonKey()
  List<TopProductModel> get topProducts {
    if (_topProducts is EqualUnmodifiableListView) return _topProducts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_topProducts);
  }

  @override
  String toString() {
    return 'DailyReportModel(date: $date, summary: $summary, paymentBreakdown: $paymentBreakdown, topProducts: $topProducts)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DailyReportModelImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            const DeepCollectionEquality()
                .equals(other._paymentBreakdown, _paymentBreakdown) &&
            const DeepCollectionEquality()
                .equals(other._topProducts, _topProducts));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      date,
      summary,
      const DeepCollectionEquality().hash(_paymentBreakdown),
      const DeepCollectionEquality().hash(_topProducts));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DailyReportModelImplCopyWith<_$DailyReportModelImpl> get copyWith =>
      __$$DailyReportModelImplCopyWithImpl<_$DailyReportModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DailyReportModelImplToJson(
      this,
    );
  }
}

abstract class _DailyReportModel implements DailyReportModel {
  const factory _DailyReportModel(
      {required final DateTime date,
      final DailyReportSummaryModel summary,
      final List<PaymentBreakdownModel> paymentBreakdown,
      final List<TopProductModel> topProducts}) = _$DailyReportModelImpl;

  factory _DailyReportModel.fromJson(Map<String, dynamic> json) =
      _$DailyReportModelImpl.fromJson;

  @override
  DateTime get date;
  @override
  DailyReportSummaryModel get summary;
  @override
  List<PaymentBreakdownModel> get paymentBreakdown;
  @override
  List<TopProductModel> get topProducts;
  @override
  @JsonKey(ignore: true)
  _$$DailyReportModelImplCopyWith<_$DailyReportModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MonthlyReportSummaryModel _$MonthlyReportSummaryModelFromJson(
    Map<String, dynamic> json) {
  return _MonthlyReportSummaryModel.fromJson(json);
}

/// @nodoc
mixin _$MonthlyReportSummaryModel {
  @_IntConverter()
  int get totalTransactions => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get totalRevenue => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get totalDiscount => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get averageTransaction => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MonthlyReportSummaryModelCopyWith<MonthlyReportSummaryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MonthlyReportSummaryModelCopyWith<$Res> {
  factory $MonthlyReportSummaryModelCopyWith(MonthlyReportSummaryModel value,
          $Res Function(MonthlyReportSummaryModel) then) =
      _$MonthlyReportSummaryModelCopyWithImpl<$Res, MonthlyReportSummaryModel>;
  @useResult
  $Res call(
      {@_IntConverter() int totalTransactions,
      @_DoubleConverter() double totalRevenue,
      @_DoubleConverter() double totalDiscount,
      @_DoubleConverter() double averageTransaction});
}

/// @nodoc
class _$MonthlyReportSummaryModelCopyWithImpl<$Res,
        $Val extends MonthlyReportSummaryModel>
    implements $MonthlyReportSummaryModelCopyWith<$Res> {
  _$MonthlyReportSummaryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalTransactions = null,
    Object? totalRevenue = null,
    Object? totalDiscount = null,
    Object? averageTransaction = null,
  }) {
    return _then(_value.copyWith(
      totalTransactions: null == totalTransactions
          ? _value.totalTransactions
          : totalTransactions // ignore: cast_nullable_to_non_nullable
              as int,
      totalRevenue: null == totalRevenue
          ? _value.totalRevenue
          : totalRevenue // ignore: cast_nullable_to_non_nullable
              as double,
      totalDiscount: null == totalDiscount
          ? _value.totalDiscount
          : totalDiscount // ignore: cast_nullable_to_non_nullable
              as double,
      averageTransaction: null == averageTransaction
          ? _value.averageTransaction
          : averageTransaction // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MonthlyReportSummaryModelImplCopyWith<$Res>
    implements $MonthlyReportSummaryModelCopyWith<$Res> {
  factory _$$MonthlyReportSummaryModelImplCopyWith(
          _$MonthlyReportSummaryModelImpl value,
          $Res Function(_$MonthlyReportSummaryModelImpl) then) =
      __$$MonthlyReportSummaryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@_IntConverter() int totalTransactions,
      @_DoubleConverter() double totalRevenue,
      @_DoubleConverter() double totalDiscount,
      @_DoubleConverter() double averageTransaction});
}

/// @nodoc
class __$$MonthlyReportSummaryModelImplCopyWithImpl<$Res>
    extends _$MonthlyReportSummaryModelCopyWithImpl<$Res,
        _$MonthlyReportSummaryModelImpl>
    implements _$$MonthlyReportSummaryModelImplCopyWith<$Res> {
  __$$MonthlyReportSummaryModelImplCopyWithImpl(
      _$MonthlyReportSummaryModelImpl _value,
      $Res Function(_$MonthlyReportSummaryModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalTransactions = null,
    Object? totalRevenue = null,
    Object? totalDiscount = null,
    Object? averageTransaction = null,
  }) {
    return _then(_$MonthlyReportSummaryModelImpl(
      totalTransactions: null == totalTransactions
          ? _value.totalTransactions
          : totalTransactions // ignore: cast_nullable_to_non_nullable
              as int,
      totalRevenue: null == totalRevenue
          ? _value.totalRevenue
          : totalRevenue // ignore: cast_nullable_to_non_nullable
              as double,
      totalDiscount: null == totalDiscount
          ? _value.totalDiscount
          : totalDiscount // ignore: cast_nullable_to_non_nullable
              as double,
      averageTransaction: null == averageTransaction
          ? _value.averageTransaction
          : averageTransaction // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MonthlyReportSummaryModelImpl implements _MonthlyReportSummaryModel {
  const _$MonthlyReportSummaryModelImpl(
      {@_IntConverter() this.totalTransactions = 0,
      @_DoubleConverter() this.totalRevenue = 0,
      @_DoubleConverter() this.totalDiscount = 0,
      @_DoubleConverter() this.averageTransaction = 0});

  factory _$MonthlyReportSummaryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MonthlyReportSummaryModelImplFromJson(json);

  @override
  @JsonKey()
  @_IntConverter()
  final int totalTransactions;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double totalRevenue;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double totalDiscount;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double averageTransaction;

  @override
  String toString() {
    return 'MonthlyReportSummaryModel(totalTransactions: $totalTransactions, totalRevenue: $totalRevenue, totalDiscount: $totalDiscount, averageTransaction: $averageTransaction)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MonthlyReportSummaryModelImpl &&
            (identical(other.totalTransactions, totalTransactions) ||
                other.totalTransactions == totalTransactions) &&
            (identical(other.totalRevenue, totalRevenue) ||
                other.totalRevenue == totalRevenue) &&
            (identical(other.totalDiscount, totalDiscount) ||
                other.totalDiscount == totalDiscount) &&
            (identical(other.averageTransaction, averageTransaction) ||
                other.averageTransaction == averageTransaction));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, totalTransactions, totalRevenue,
      totalDiscount, averageTransaction);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MonthlyReportSummaryModelImplCopyWith<_$MonthlyReportSummaryModelImpl>
      get copyWith => __$$MonthlyReportSummaryModelImplCopyWithImpl<
          _$MonthlyReportSummaryModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MonthlyReportSummaryModelImplToJson(
      this,
    );
  }
}

abstract class _MonthlyReportSummaryModel implements MonthlyReportSummaryModel {
  const factory _MonthlyReportSummaryModel(
          {@_IntConverter() final int totalTransactions,
          @_DoubleConverter() final double totalRevenue,
          @_DoubleConverter() final double totalDiscount,
          @_DoubleConverter() final double averageTransaction}) =
      _$MonthlyReportSummaryModelImpl;

  factory _MonthlyReportSummaryModel.fromJson(Map<String, dynamic> json) =
      _$MonthlyReportSummaryModelImpl.fromJson;

  @override
  @_IntConverter()
  int get totalTransactions;
  @override
  @_DoubleConverter()
  double get totalRevenue;
  @override
  @_DoubleConverter()
  double get totalDiscount;
  @override
  @_DoubleConverter()
  double get averageTransaction;
  @override
  @JsonKey(ignore: true)
  _$$MonthlyReportSummaryModelImplCopyWith<_$MonthlyReportSummaryModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

MonthlyReportModel _$MonthlyReportModelFromJson(Map<String, dynamic> json) {
  return _MonthlyReportModel.fromJson(json);
}

/// @nodoc
mixin _$MonthlyReportModel {
  @_IntConverter()
  int get year => throw _privateConstructorUsedError;
  @_IntConverter()
  int get month => throw _privateConstructorUsedError;
  MonthlyReportSummaryModel get summary => throw _privateConstructorUsedError;
  List<PaymentBreakdownModel> get paymentBreakdown =>
      throw _privateConstructorUsedError;
  List<TopProductModel> get topProducts => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MonthlyReportModelCopyWith<MonthlyReportModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MonthlyReportModelCopyWith<$Res> {
  factory $MonthlyReportModelCopyWith(
          MonthlyReportModel value, $Res Function(MonthlyReportModel) then) =
      _$MonthlyReportModelCopyWithImpl<$Res, MonthlyReportModel>;
  @useResult
  $Res call(
      {@_IntConverter() int year,
      @_IntConverter() int month,
      MonthlyReportSummaryModel summary,
      List<PaymentBreakdownModel> paymentBreakdown,
      List<TopProductModel> topProducts});

  $MonthlyReportSummaryModelCopyWith<$Res> get summary;
}

/// @nodoc
class _$MonthlyReportModelCopyWithImpl<$Res, $Val extends MonthlyReportModel>
    implements $MonthlyReportModelCopyWith<$Res> {
  _$MonthlyReportModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? year = null,
    Object? month = null,
    Object? summary = null,
    Object? paymentBreakdown = null,
    Object? topProducts = null,
  }) {
    return _then(_value.copyWith(
      year: null == year
          ? _value.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
      month: null == month
          ? _value.month
          : month // ignore: cast_nullable_to_non_nullable
              as int,
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as MonthlyReportSummaryModel,
      paymentBreakdown: null == paymentBreakdown
          ? _value.paymentBreakdown
          : paymentBreakdown // ignore: cast_nullable_to_non_nullable
              as List<PaymentBreakdownModel>,
      topProducts: null == topProducts
          ? _value.topProducts
          : topProducts // ignore: cast_nullable_to_non_nullable
              as List<TopProductModel>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MonthlyReportSummaryModelCopyWith<$Res> get summary {
    return $MonthlyReportSummaryModelCopyWith<$Res>(_value.summary, (value) {
      return _then(_value.copyWith(summary: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MonthlyReportModelImplCopyWith<$Res>
    implements $MonthlyReportModelCopyWith<$Res> {
  factory _$$MonthlyReportModelImplCopyWith(_$MonthlyReportModelImpl value,
          $Res Function(_$MonthlyReportModelImpl) then) =
      __$$MonthlyReportModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@_IntConverter() int year,
      @_IntConverter() int month,
      MonthlyReportSummaryModel summary,
      List<PaymentBreakdownModel> paymentBreakdown,
      List<TopProductModel> topProducts});

  @override
  $MonthlyReportSummaryModelCopyWith<$Res> get summary;
}

/// @nodoc
class __$$MonthlyReportModelImplCopyWithImpl<$Res>
    extends _$MonthlyReportModelCopyWithImpl<$Res, _$MonthlyReportModelImpl>
    implements _$$MonthlyReportModelImplCopyWith<$Res> {
  __$$MonthlyReportModelImplCopyWithImpl(_$MonthlyReportModelImpl _value,
      $Res Function(_$MonthlyReportModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? year = null,
    Object? month = null,
    Object? summary = null,
    Object? paymentBreakdown = null,
    Object? topProducts = null,
  }) {
    return _then(_$MonthlyReportModelImpl(
      year: null == year
          ? _value.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
      month: null == month
          ? _value.month
          : month // ignore: cast_nullable_to_non_nullable
              as int,
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as MonthlyReportSummaryModel,
      paymentBreakdown: null == paymentBreakdown
          ? _value._paymentBreakdown
          : paymentBreakdown // ignore: cast_nullable_to_non_nullable
              as List<PaymentBreakdownModel>,
      topProducts: null == topProducts
          ? _value._topProducts
          : topProducts // ignore: cast_nullable_to_non_nullable
              as List<TopProductModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MonthlyReportModelImpl implements _MonthlyReportModel {
  const _$MonthlyReportModelImpl(
      {@_IntConverter() this.year = 0,
      @_IntConverter() this.month = 0,
      this.summary = const MonthlyReportSummaryModel(),
      final List<PaymentBreakdownModel> paymentBreakdown = const [],
      final List<TopProductModel> topProducts = const []})
      : _paymentBreakdown = paymentBreakdown,
        _topProducts = topProducts;

  factory _$MonthlyReportModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MonthlyReportModelImplFromJson(json);

  @override
  @JsonKey()
  @_IntConverter()
  final int year;
  @override
  @JsonKey()
  @_IntConverter()
  final int month;
  @override
  @JsonKey()
  final MonthlyReportSummaryModel summary;
  final List<PaymentBreakdownModel> _paymentBreakdown;
  @override
  @JsonKey()
  List<PaymentBreakdownModel> get paymentBreakdown {
    if (_paymentBreakdown is EqualUnmodifiableListView)
      return _paymentBreakdown;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_paymentBreakdown);
  }

  final List<TopProductModel> _topProducts;
  @override
  @JsonKey()
  List<TopProductModel> get topProducts {
    if (_topProducts is EqualUnmodifiableListView) return _topProducts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_topProducts);
  }

  @override
  String toString() {
    return 'MonthlyReportModel(year: $year, month: $month, summary: $summary, paymentBreakdown: $paymentBreakdown, topProducts: $topProducts)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MonthlyReportModelImpl &&
            (identical(other.year, year) || other.year == year) &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            const DeepCollectionEquality()
                .equals(other._paymentBreakdown, _paymentBreakdown) &&
            const DeepCollectionEquality()
                .equals(other._topProducts, _topProducts));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      year,
      month,
      summary,
      const DeepCollectionEquality().hash(_paymentBreakdown),
      const DeepCollectionEquality().hash(_topProducts));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MonthlyReportModelImplCopyWith<_$MonthlyReportModelImpl> get copyWith =>
      __$$MonthlyReportModelImplCopyWithImpl<_$MonthlyReportModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MonthlyReportModelImplToJson(
      this,
    );
  }
}

abstract class _MonthlyReportModel implements MonthlyReportModel {
  const factory _MonthlyReportModel(
      {@_IntConverter() final int year,
      @_IntConverter() final int month,
      final MonthlyReportSummaryModel summary,
      final List<PaymentBreakdownModel> paymentBreakdown,
      final List<TopProductModel> topProducts}) = _$MonthlyReportModelImpl;

  factory _MonthlyReportModel.fromJson(Map<String, dynamic> json) =
      _$MonthlyReportModelImpl.fromJson;

  @override
  @_IntConverter()
  int get year;
  @override
  @_IntConverter()
  int get month;
  @override
  MonthlyReportSummaryModel get summary;
  @override
  List<PaymentBreakdownModel> get paymentBreakdown;
  @override
  List<TopProductModel> get topProducts;
  @override
  @JsonKey(ignore: true)
  _$$MonthlyReportModelImplCopyWith<_$MonthlyReportModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CashierInfoModel _$CashierInfoModelFromJson(Map<String, dynamic> json) {
  return _CashierInfoModel.fromJson(json);
}

/// @nodoc
mixin _$CashierInfoModel {
  String? get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CashierInfoModelCopyWith<CashierInfoModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CashierInfoModelCopyWith<$Res> {
  factory $CashierInfoModelCopyWith(
          CashierInfoModel value, $Res Function(CashierInfoModel) then) =
      _$CashierInfoModelCopyWithImpl<$Res, CashierInfoModel>;
  @useResult
  $Res call({String? id, String name, String? username});
}

/// @nodoc
class _$CashierInfoModelCopyWithImpl<$Res, $Val extends CashierInfoModel>
    implements $CashierInfoModelCopyWith<$Res> {
  _$CashierInfoModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = null,
    Object? username = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CashierInfoModelImplCopyWith<$Res>
    implements $CashierInfoModelCopyWith<$Res> {
  factory _$$CashierInfoModelImplCopyWith(_$CashierInfoModelImpl value,
          $Res Function(_$CashierInfoModelImpl) then) =
      __$$CashierInfoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? id, String name, String? username});
}

/// @nodoc
class __$$CashierInfoModelImplCopyWithImpl<$Res>
    extends _$CashierInfoModelCopyWithImpl<$Res, _$CashierInfoModelImpl>
    implements _$$CashierInfoModelImplCopyWith<$Res> {
  __$$CashierInfoModelImplCopyWithImpl(_$CashierInfoModelImpl _value,
      $Res Function(_$CashierInfoModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = null,
    Object? username = freezed,
  }) {
    return _then(_$CashierInfoModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CashierInfoModelImpl implements _CashierInfoModel {
  const _$CashierInfoModelImpl(
      {this.id, this.name = 'Tidak diketahui', this.username});

  factory _$CashierInfoModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CashierInfoModelImplFromJson(json);

  @override
  final String? id;
  @override
  @JsonKey()
  final String name;
  @override
  final String? username;

  @override
  String toString() {
    return 'CashierInfoModel(id: $id, name: $name, username: $username)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CashierInfoModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.username, username) ||
                other.username == username));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, username);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CashierInfoModelImplCopyWith<_$CashierInfoModelImpl> get copyWith =>
      __$$CashierInfoModelImplCopyWithImpl<_$CashierInfoModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CashierInfoModelImplToJson(
      this,
    );
  }
}

abstract class _CashierInfoModel implements CashierInfoModel {
  const factory _CashierInfoModel(
      {final String? id,
      final String name,
      final String? username}) = _$CashierInfoModelImpl;

  factory _CashierInfoModel.fromJson(Map<String, dynamic> json) =
      _$CashierInfoModelImpl.fromJson;

  @override
  String? get id;
  @override
  String get name;
  @override
  String? get username;
  @override
  @JsonKey(ignore: true)
  _$$CashierInfoModelImplCopyWith<_$CashierInfoModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CashierPerformanceModel _$CashierPerformanceModelFromJson(
    Map<String, dynamic> json) {
  return _CashierPerformanceModel.fromJson(json);
}

/// @nodoc
mixin _$CashierPerformanceModel {
  CashierInfoModel? get cashier => throw _privateConstructorUsedError;
  @_IntConverter()
  int get totalTransactions => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get totalRevenue => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get averageTransaction => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CashierPerformanceModelCopyWith<CashierPerformanceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CashierPerformanceModelCopyWith<$Res> {
  factory $CashierPerformanceModelCopyWith(CashierPerformanceModel value,
          $Res Function(CashierPerformanceModel) then) =
      _$CashierPerformanceModelCopyWithImpl<$Res, CashierPerformanceModel>;
  @useResult
  $Res call(
      {CashierInfoModel? cashier,
      @_IntConverter() int totalTransactions,
      @_DoubleConverter() double totalRevenue,
      @_DoubleConverter() double averageTransaction});

  $CashierInfoModelCopyWith<$Res>? get cashier;
}

/// @nodoc
class _$CashierPerformanceModelCopyWithImpl<$Res,
        $Val extends CashierPerformanceModel>
    implements $CashierPerformanceModelCopyWith<$Res> {
  _$CashierPerformanceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cashier = freezed,
    Object? totalTransactions = null,
    Object? totalRevenue = null,
    Object? averageTransaction = null,
  }) {
    return _then(_value.copyWith(
      cashier: freezed == cashier
          ? _value.cashier
          : cashier // ignore: cast_nullable_to_non_nullable
              as CashierInfoModel?,
      totalTransactions: null == totalTransactions
          ? _value.totalTransactions
          : totalTransactions // ignore: cast_nullable_to_non_nullable
              as int,
      totalRevenue: null == totalRevenue
          ? _value.totalRevenue
          : totalRevenue // ignore: cast_nullable_to_non_nullable
              as double,
      averageTransaction: null == averageTransaction
          ? _value.averageTransaction
          : averageTransaction // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CashierInfoModelCopyWith<$Res>? get cashier {
    if (_value.cashier == null) {
      return null;
    }

    return $CashierInfoModelCopyWith<$Res>(_value.cashier!, (value) {
      return _then(_value.copyWith(cashier: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CashierPerformanceModelImplCopyWith<$Res>
    implements $CashierPerformanceModelCopyWith<$Res> {
  factory _$$CashierPerformanceModelImplCopyWith(
          _$CashierPerformanceModelImpl value,
          $Res Function(_$CashierPerformanceModelImpl) then) =
      __$$CashierPerformanceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {CashierInfoModel? cashier,
      @_IntConverter() int totalTransactions,
      @_DoubleConverter() double totalRevenue,
      @_DoubleConverter() double averageTransaction});

  @override
  $CashierInfoModelCopyWith<$Res>? get cashier;
}

/// @nodoc
class __$$CashierPerformanceModelImplCopyWithImpl<$Res>
    extends _$CashierPerformanceModelCopyWithImpl<$Res,
        _$CashierPerformanceModelImpl>
    implements _$$CashierPerformanceModelImplCopyWith<$Res> {
  __$$CashierPerformanceModelImplCopyWithImpl(
      _$CashierPerformanceModelImpl _value,
      $Res Function(_$CashierPerformanceModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cashier = freezed,
    Object? totalTransactions = null,
    Object? totalRevenue = null,
    Object? averageTransaction = null,
  }) {
    return _then(_$CashierPerformanceModelImpl(
      cashier: freezed == cashier
          ? _value.cashier
          : cashier // ignore: cast_nullable_to_non_nullable
              as CashierInfoModel?,
      totalTransactions: null == totalTransactions
          ? _value.totalTransactions
          : totalTransactions // ignore: cast_nullable_to_non_nullable
              as int,
      totalRevenue: null == totalRevenue
          ? _value.totalRevenue
          : totalRevenue // ignore: cast_nullable_to_non_nullable
              as double,
      averageTransaction: null == averageTransaction
          ? _value.averageTransaction
          : averageTransaction // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CashierPerformanceModelImpl implements _CashierPerformanceModel {
  const _$CashierPerformanceModelImpl(
      {this.cashier,
      @_IntConverter() this.totalTransactions = 0,
      @_DoubleConverter() this.totalRevenue = 0,
      @_DoubleConverter() this.averageTransaction = 0});

  factory _$CashierPerformanceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CashierPerformanceModelImplFromJson(json);

  @override
  final CashierInfoModel? cashier;
  @override
  @JsonKey()
  @_IntConverter()
  final int totalTransactions;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double totalRevenue;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double averageTransaction;

  @override
  String toString() {
    return 'CashierPerformanceModel(cashier: $cashier, totalTransactions: $totalTransactions, totalRevenue: $totalRevenue, averageTransaction: $averageTransaction)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CashierPerformanceModelImpl &&
            (identical(other.cashier, cashier) || other.cashier == cashier) &&
            (identical(other.totalTransactions, totalTransactions) ||
                other.totalTransactions == totalTransactions) &&
            (identical(other.totalRevenue, totalRevenue) ||
                other.totalRevenue == totalRevenue) &&
            (identical(other.averageTransaction, averageTransaction) ||
                other.averageTransaction == averageTransaction));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, cashier, totalTransactions,
      totalRevenue, averageTransaction);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CashierPerformanceModelImplCopyWith<_$CashierPerformanceModelImpl>
      get copyWith => __$$CashierPerformanceModelImplCopyWithImpl<
          _$CashierPerformanceModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CashierPerformanceModelImplToJson(
      this,
    );
  }
}

abstract class _CashierPerformanceModel implements CashierPerformanceModel {
  const factory _CashierPerformanceModel(
          {final CashierInfoModel? cashier,
          @_IntConverter() final int totalTransactions,
          @_DoubleConverter() final double totalRevenue,
          @_DoubleConverter() final double averageTransaction}) =
      _$CashierPerformanceModelImpl;

  factory _CashierPerformanceModel.fromJson(Map<String, dynamic> json) =
      _$CashierPerformanceModelImpl.fromJson;

  @override
  CashierInfoModel? get cashier;
  @override
  @_IntConverter()
  int get totalTransactions;
  @override
  @_DoubleConverter()
  double get totalRevenue;
  @override
  @_DoubleConverter()
  double get averageTransaction;
  @override
  @JsonKey(ignore: true)
  _$$CashierPerformanceModelImplCopyWith<_$CashierPerformanceModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
