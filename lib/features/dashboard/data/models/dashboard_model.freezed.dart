// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LowStockItemModel _$LowStockItemModelFromJson(Map<String, dynamic> json) {
  return _LowStockItemModel.fromJson(json);
}

/// @nodoc
mixin _$LowStockItemModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @_IntConverter()
  int get stock => throw _privateConstructorUsedError;
  @_IntConverter()
  int get minStock => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LowStockItemModelCopyWith<LowStockItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LowStockItemModelCopyWith<$Res> {
  factory $LowStockItemModelCopyWith(
          LowStockItemModel value, $Res Function(LowStockItemModel) then) =
      _$LowStockItemModelCopyWithImpl<$Res, LowStockItemModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      @_IntConverter() int stock,
      @_IntConverter() int minStock});
}

/// @nodoc
class _$LowStockItemModelCopyWithImpl<$Res, $Val extends LowStockItemModel>
    implements $LowStockItemModelCopyWith<$Res> {
  _$LowStockItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? stock = null,
    Object? minStock = null,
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
      stock: null == stock
          ? _value.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as int,
      minStock: null == minStock
          ? _value.minStock
          : minStock // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LowStockItemModelImplCopyWith<$Res>
    implements $LowStockItemModelCopyWith<$Res> {
  factory _$$LowStockItemModelImplCopyWith(_$LowStockItemModelImpl value,
          $Res Function(_$LowStockItemModelImpl) then) =
      __$$LowStockItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      @_IntConverter() int stock,
      @_IntConverter() int minStock});
}

/// @nodoc
class __$$LowStockItemModelImplCopyWithImpl<$Res>
    extends _$LowStockItemModelCopyWithImpl<$Res, _$LowStockItemModelImpl>
    implements _$$LowStockItemModelImplCopyWith<$Res> {
  __$$LowStockItemModelImplCopyWithImpl(_$LowStockItemModelImpl _value,
      $Res Function(_$LowStockItemModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? stock = null,
    Object? minStock = null,
  }) {
    return _then(_$LowStockItemModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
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
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LowStockItemModelImpl implements _LowStockItemModel {
  const _$LowStockItemModelImpl(
      {required this.id,
      required this.name,
      @_IntConverter() required this.stock,
      @_IntConverter() required this.minStock});

  factory _$LowStockItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LowStockItemModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @_IntConverter()
  final int stock;
  @override
  @_IntConverter()
  final int minStock;

  @override
  String toString() {
    return 'LowStockItemModel(id: $id, name: $name, stock: $stock, minStock: $minStock)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LowStockItemModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.stock, stock) || other.stock == stock) &&
            (identical(other.minStock, minStock) ||
                other.minStock == minStock));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, stock, minStock);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LowStockItemModelImplCopyWith<_$LowStockItemModelImpl> get copyWith =>
      __$$LowStockItemModelImplCopyWithImpl<_$LowStockItemModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LowStockItemModelImplToJson(
      this,
    );
  }
}

abstract class _LowStockItemModel implements LowStockItemModel {
  const factory _LowStockItemModel(
      {required final String id,
      required final String name,
      @_IntConverter() required final int stock,
      @_IntConverter() required final int minStock}) = _$LowStockItemModelImpl;

  factory _LowStockItemModel.fromJson(Map<String, dynamic> json) =
      _$LowStockItemModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @_IntConverter()
  int get stock;
  @override
  @_IntConverter()
  int get minStock;
  @override
  @JsonKey(ignore: true)
  _$$LowStockItemModelImplCopyWith<_$LowStockItemModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RecentTransactionModel _$RecentTransactionModelFromJson(
    Map<String, dynamic> json) {
  return _RecentTransactionModel.fromJson(json);
}

/// @nodoc
mixin _$RecentTransactionModel {
  String get id => throw _privateConstructorUsedError;
  String get invoiceNumber => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get total => throw _privateConstructorUsedError;
  String get cashierName => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RecentTransactionModelCopyWith<RecentTransactionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecentTransactionModelCopyWith<$Res> {
  factory $RecentTransactionModelCopyWith(RecentTransactionModel value,
          $Res Function(RecentTransactionModel) then) =
      _$RecentTransactionModelCopyWithImpl<$Res, RecentTransactionModel>;
  @useResult
  $Res call(
      {String id,
      String invoiceNumber,
      @_DoubleConverter() double total,
      String cashierName,
      DateTime createdAt});
}

/// @nodoc
class _$RecentTransactionModelCopyWithImpl<$Res,
        $Val extends RecentTransactionModel>
    implements $RecentTransactionModelCopyWith<$Res> {
  _$RecentTransactionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? invoiceNumber = null,
    Object? total = null,
    Object? cashierName = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      invoiceNumber: null == invoiceNumber
          ? _value.invoiceNumber
          : invoiceNumber // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as double,
      cashierName: null == cashierName
          ? _value.cashierName
          : cashierName // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RecentTransactionModelImplCopyWith<$Res>
    implements $RecentTransactionModelCopyWith<$Res> {
  factory _$$RecentTransactionModelImplCopyWith(
          _$RecentTransactionModelImpl value,
          $Res Function(_$RecentTransactionModelImpl) then) =
      __$$RecentTransactionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String invoiceNumber,
      @_DoubleConverter() double total,
      String cashierName,
      DateTime createdAt});
}

/// @nodoc
class __$$RecentTransactionModelImplCopyWithImpl<$Res>
    extends _$RecentTransactionModelCopyWithImpl<$Res,
        _$RecentTransactionModelImpl>
    implements _$$RecentTransactionModelImplCopyWith<$Res> {
  __$$RecentTransactionModelImplCopyWithImpl(
      _$RecentTransactionModelImpl _value,
      $Res Function(_$RecentTransactionModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? invoiceNumber = null,
    Object? total = null,
    Object? cashierName = null,
    Object? createdAt = null,
  }) {
    return _then(_$RecentTransactionModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      invoiceNumber: null == invoiceNumber
          ? _value.invoiceNumber
          : invoiceNumber // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as double,
      cashierName: null == cashierName
          ? _value.cashierName
          : cashierName // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RecentTransactionModelImpl implements _RecentTransactionModel {
  const _$RecentTransactionModelImpl(
      {required this.id,
      required this.invoiceNumber,
      @_DoubleConverter() required this.total,
      required this.cashierName,
      required this.createdAt});

  factory _$RecentTransactionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecentTransactionModelImplFromJson(json);

  @override
  final String id;
  @override
  final String invoiceNumber;
  @override
  @_DoubleConverter()
  final double total;
  @override
  final String cashierName;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'RecentTransactionModel(id: $id, invoiceNumber: $invoiceNumber, total: $total, cashierName: $cashierName, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecentTransactionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.invoiceNumber, invoiceNumber) ||
                other.invoiceNumber == invoiceNumber) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.cashierName, cashierName) ||
                other.cashierName == cashierName) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, invoiceNumber, total, cashierName, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RecentTransactionModelImplCopyWith<_$RecentTransactionModelImpl>
      get copyWith => __$$RecentTransactionModelImplCopyWithImpl<
          _$RecentTransactionModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RecentTransactionModelImplToJson(
      this,
    );
  }
}

abstract class _RecentTransactionModel implements RecentTransactionModel {
  const factory _RecentTransactionModel(
      {required final String id,
      required final String invoiceNumber,
      @_DoubleConverter() required final double total,
      required final String cashierName,
      required final DateTime createdAt}) = _$RecentTransactionModelImpl;

  factory _RecentTransactionModel.fromJson(Map<String, dynamic> json) =
      _$RecentTransactionModelImpl.fromJson;

  @override
  String get id;
  @override
  String get invoiceNumber;
  @override
  @_DoubleConverter()
  double get total;
  @override
  String get cashierName;
  @override
  DateTime get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$RecentTransactionModelImplCopyWith<_$RecentTransactionModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

DashboardSummaryModel _$DashboardSummaryModelFromJson(
    Map<String, dynamic> json) {
  return _DashboardSummaryModel.fromJson(json);
}

/// @nodoc
mixin _$DashboardSummaryModel {
  @_DoubleConverter()
  double get todaySales => throw _privateConstructorUsedError;
  @_IntConverter()
  int get todayTransactions => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get monthSales => throw _privateConstructorUsedError;
  @_IntConverter()
  int get monthTransactions => throw _privateConstructorUsedError;
  List<LowStockItemModel> get lowStockProducts =>
      throw _privateConstructorUsedError;
  List<RecentTransactionModel> get recentTransactions =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DashboardSummaryModelCopyWith<DashboardSummaryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardSummaryModelCopyWith<$Res> {
  factory $DashboardSummaryModelCopyWith(DashboardSummaryModel value,
          $Res Function(DashboardSummaryModel) then) =
      _$DashboardSummaryModelCopyWithImpl<$Res, DashboardSummaryModel>;
  @useResult
  $Res call(
      {@_DoubleConverter() double todaySales,
      @_IntConverter() int todayTransactions,
      @_DoubleConverter() double monthSales,
      @_IntConverter() int monthTransactions,
      List<LowStockItemModel> lowStockProducts,
      List<RecentTransactionModel> recentTransactions});
}

/// @nodoc
class _$DashboardSummaryModelCopyWithImpl<$Res,
        $Val extends DashboardSummaryModel>
    implements $DashboardSummaryModelCopyWith<$Res> {
  _$DashboardSummaryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? todaySales = null,
    Object? todayTransactions = null,
    Object? monthSales = null,
    Object? monthTransactions = null,
    Object? lowStockProducts = null,
    Object? recentTransactions = null,
  }) {
    return _then(_value.copyWith(
      todaySales: null == todaySales
          ? _value.todaySales
          : todaySales // ignore: cast_nullable_to_non_nullable
              as double,
      todayTransactions: null == todayTransactions
          ? _value.todayTransactions
          : todayTransactions // ignore: cast_nullable_to_non_nullable
              as int,
      monthSales: null == monthSales
          ? _value.monthSales
          : monthSales // ignore: cast_nullable_to_non_nullable
              as double,
      monthTransactions: null == monthTransactions
          ? _value.monthTransactions
          : monthTransactions // ignore: cast_nullable_to_non_nullable
              as int,
      lowStockProducts: null == lowStockProducts
          ? _value.lowStockProducts
          : lowStockProducts // ignore: cast_nullable_to_non_nullable
              as List<LowStockItemModel>,
      recentTransactions: null == recentTransactions
          ? _value.recentTransactions
          : recentTransactions // ignore: cast_nullable_to_non_nullable
              as List<RecentTransactionModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DashboardSummaryModelImplCopyWith<$Res>
    implements $DashboardSummaryModelCopyWith<$Res> {
  factory _$$DashboardSummaryModelImplCopyWith(
          _$DashboardSummaryModelImpl value,
          $Res Function(_$DashboardSummaryModelImpl) then) =
      __$$DashboardSummaryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@_DoubleConverter() double todaySales,
      @_IntConverter() int todayTransactions,
      @_DoubleConverter() double monthSales,
      @_IntConverter() int monthTransactions,
      List<LowStockItemModel> lowStockProducts,
      List<RecentTransactionModel> recentTransactions});
}

/// @nodoc
class __$$DashboardSummaryModelImplCopyWithImpl<$Res>
    extends _$DashboardSummaryModelCopyWithImpl<$Res,
        _$DashboardSummaryModelImpl>
    implements _$$DashboardSummaryModelImplCopyWith<$Res> {
  __$$DashboardSummaryModelImplCopyWithImpl(_$DashboardSummaryModelImpl _value,
      $Res Function(_$DashboardSummaryModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? todaySales = null,
    Object? todayTransactions = null,
    Object? monthSales = null,
    Object? monthTransactions = null,
    Object? lowStockProducts = null,
    Object? recentTransactions = null,
  }) {
    return _then(_$DashboardSummaryModelImpl(
      todaySales: null == todaySales
          ? _value.todaySales
          : todaySales // ignore: cast_nullable_to_non_nullable
              as double,
      todayTransactions: null == todayTransactions
          ? _value.todayTransactions
          : todayTransactions // ignore: cast_nullable_to_non_nullable
              as int,
      monthSales: null == monthSales
          ? _value.monthSales
          : monthSales // ignore: cast_nullable_to_non_nullable
              as double,
      monthTransactions: null == monthTransactions
          ? _value.monthTransactions
          : monthTransactions // ignore: cast_nullable_to_non_nullable
              as int,
      lowStockProducts: null == lowStockProducts
          ? _value._lowStockProducts
          : lowStockProducts // ignore: cast_nullable_to_non_nullable
              as List<LowStockItemModel>,
      recentTransactions: null == recentTransactions
          ? _value._recentTransactions
          : recentTransactions // ignore: cast_nullable_to_non_nullable
              as List<RecentTransactionModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DashboardSummaryModelImpl implements _DashboardSummaryModel {
  const _$DashboardSummaryModelImpl(
      {@_DoubleConverter() this.todaySales = 0,
      @_IntConverter() this.todayTransactions = 0,
      @_DoubleConverter() this.monthSales = 0,
      @_IntConverter() this.monthTransactions = 0,
      final List<LowStockItemModel> lowStockProducts = const [],
      final List<RecentTransactionModel> recentTransactions = const []})
      : _lowStockProducts = lowStockProducts,
        _recentTransactions = recentTransactions;

  factory _$DashboardSummaryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardSummaryModelImplFromJson(json);

  @override
  @JsonKey()
  @_DoubleConverter()
  final double todaySales;
  @override
  @JsonKey()
  @_IntConverter()
  final int todayTransactions;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double monthSales;
  @override
  @JsonKey()
  @_IntConverter()
  final int monthTransactions;
  final List<LowStockItemModel> _lowStockProducts;
  @override
  @JsonKey()
  List<LowStockItemModel> get lowStockProducts {
    if (_lowStockProducts is EqualUnmodifiableListView)
      return _lowStockProducts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lowStockProducts);
  }

  final List<RecentTransactionModel> _recentTransactions;
  @override
  @JsonKey()
  List<RecentTransactionModel> get recentTransactions {
    if (_recentTransactions is EqualUnmodifiableListView)
      return _recentTransactions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recentTransactions);
  }

  @override
  String toString() {
    return 'DashboardSummaryModel(todaySales: $todaySales, todayTransactions: $todayTransactions, monthSales: $monthSales, monthTransactions: $monthTransactions, lowStockProducts: $lowStockProducts, recentTransactions: $recentTransactions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardSummaryModelImpl &&
            (identical(other.todaySales, todaySales) ||
                other.todaySales == todaySales) &&
            (identical(other.todayTransactions, todayTransactions) ||
                other.todayTransactions == todayTransactions) &&
            (identical(other.monthSales, monthSales) ||
                other.monthSales == monthSales) &&
            (identical(other.monthTransactions, monthTransactions) ||
                other.monthTransactions == monthTransactions) &&
            const DeepCollectionEquality()
                .equals(other._lowStockProducts, _lowStockProducts) &&
            const DeepCollectionEquality()
                .equals(other._recentTransactions, _recentTransactions));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      todaySales,
      todayTransactions,
      monthSales,
      monthTransactions,
      const DeepCollectionEquality().hash(_lowStockProducts),
      const DeepCollectionEquality().hash(_recentTransactions));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardSummaryModelImplCopyWith<_$DashboardSummaryModelImpl>
      get copyWith => __$$DashboardSummaryModelImplCopyWithImpl<
          _$DashboardSummaryModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardSummaryModelImplToJson(
      this,
    );
  }
}

abstract class _DashboardSummaryModel implements DashboardSummaryModel {
  const factory _DashboardSummaryModel(
          {@_DoubleConverter() final double todaySales,
          @_IntConverter() final int todayTransactions,
          @_DoubleConverter() final double monthSales,
          @_IntConverter() final int monthTransactions,
          final List<LowStockItemModel> lowStockProducts,
          final List<RecentTransactionModel> recentTransactions}) =
      _$DashboardSummaryModelImpl;

  factory _DashboardSummaryModel.fromJson(Map<String, dynamic> json) =
      _$DashboardSummaryModelImpl.fromJson;

  @override
  @_DoubleConverter()
  double get todaySales;
  @override
  @_IntConverter()
  int get todayTransactions;
  @override
  @_DoubleConverter()
  double get monthSales;
  @override
  @_IntConverter()
  int get monthTransactions;
  @override
  List<LowStockItemModel> get lowStockProducts;
  @override
  List<RecentTransactionModel> get recentTransactions;
  @override
  @JsonKey(ignore: true)
  _$$DashboardSummaryModelImplCopyWith<_$DashboardSummaryModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
