// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TransactionResponseModel _$TransactionResponseModelFromJson(
    Map<String, dynamic> json) {
  return _TransactionResponseModel.fromJson(json);
}

/// @nodoc
mixin _$TransactionResponseModel {
  String get id => throw _privateConstructorUsedError;
  String get invoiceNo => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get subtotal => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get discountAmount => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get taxAmount => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get totalAmount => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get paidAmount => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get changeAmount => throw _privateConstructorUsedError;
  String get paymentMethod => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  List<TransactionItemResponseModel> get items =>
      throw _privateConstructorUsedError;
  CashierModel? get cashier => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TransactionResponseModelCopyWith<TransactionResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionResponseModelCopyWith<$Res> {
  factory $TransactionResponseModelCopyWith(TransactionResponseModel value,
          $Res Function(TransactionResponseModel) then) =
      _$TransactionResponseModelCopyWithImpl<$Res, TransactionResponseModel>;
  @useResult
  $Res call(
      {String id,
      String invoiceNo,
      @_DoubleConverter() double subtotal,
      @_DoubleConverter() double discountAmount,
      @_DoubleConverter() double taxAmount,
      @_DoubleConverter() double totalAmount,
      @_DoubleConverter() double paidAmount,
      @_DoubleConverter() double changeAmount,
      String paymentMethod,
      String status,
      String? notes,
      String createdAt,
      List<TransactionItemResponseModel> items,
      CashierModel? cashier});

  $CashierModelCopyWith<$Res>? get cashier;
}

/// @nodoc
class _$TransactionResponseModelCopyWithImpl<$Res,
        $Val extends TransactionResponseModel>
    implements $TransactionResponseModelCopyWith<$Res> {
  _$TransactionResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? invoiceNo = null,
    Object? subtotal = null,
    Object? discountAmount = null,
    Object? taxAmount = null,
    Object? totalAmount = null,
    Object? paidAmount = null,
    Object? changeAmount = null,
    Object? paymentMethod = null,
    Object? status = null,
    Object? notes = freezed,
    Object? createdAt = null,
    Object? items = null,
    Object? cashier = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      invoiceNo: null == invoiceNo
          ? _value.invoiceNo
          : invoiceNo // ignore: cast_nullable_to_non_nullable
              as String,
      subtotal: null == subtotal
          ? _value.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
      discountAmount: null == discountAmount
          ? _value.discountAmount
          : discountAmount // ignore: cast_nullable_to_non_nullable
              as double,
      taxAmount: null == taxAmount
          ? _value.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      paidAmount: null == paidAmount
          ? _value.paidAmount
          : paidAmount // ignore: cast_nullable_to_non_nullable
              as double,
      changeAmount: null == changeAmount
          ? _value.changeAmount
          : changeAmount // ignore: cast_nullable_to_non_nullable
              as double,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<TransactionItemResponseModel>,
      cashier: freezed == cashier
          ? _value.cashier
          : cashier // ignore: cast_nullable_to_non_nullable
              as CashierModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CashierModelCopyWith<$Res>? get cashier {
    if (_value.cashier == null) {
      return null;
    }

    return $CashierModelCopyWith<$Res>(_value.cashier!, (value) {
      return _then(_value.copyWith(cashier: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TransactionResponseModelImplCopyWith<$Res>
    implements $TransactionResponseModelCopyWith<$Res> {
  factory _$$TransactionResponseModelImplCopyWith(
          _$TransactionResponseModelImpl value,
          $Res Function(_$TransactionResponseModelImpl) then) =
      __$$TransactionResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String invoiceNo,
      @_DoubleConverter() double subtotal,
      @_DoubleConverter() double discountAmount,
      @_DoubleConverter() double taxAmount,
      @_DoubleConverter() double totalAmount,
      @_DoubleConverter() double paidAmount,
      @_DoubleConverter() double changeAmount,
      String paymentMethod,
      String status,
      String? notes,
      String createdAt,
      List<TransactionItemResponseModel> items,
      CashierModel? cashier});

  @override
  $CashierModelCopyWith<$Res>? get cashier;
}

/// @nodoc
class __$$TransactionResponseModelImplCopyWithImpl<$Res>
    extends _$TransactionResponseModelCopyWithImpl<$Res,
        _$TransactionResponseModelImpl>
    implements _$$TransactionResponseModelImplCopyWith<$Res> {
  __$$TransactionResponseModelImplCopyWithImpl(
      _$TransactionResponseModelImpl _value,
      $Res Function(_$TransactionResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? invoiceNo = null,
    Object? subtotal = null,
    Object? discountAmount = null,
    Object? taxAmount = null,
    Object? totalAmount = null,
    Object? paidAmount = null,
    Object? changeAmount = null,
    Object? paymentMethod = null,
    Object? status = null,
    Object? notes = freezed,
    Object? createdAt = null,
    Object? items = null,
    Object? cashier = freezed,
  }) {
    return _then(_$TransactionResponseModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      invoiceNo: null == invoiceNo
          ? _value.invoiceNo
          : invoiceNo // ignore: cast_nullable_to_non_nullable
              as String,
      subtotal: null == subtotal
          ? _value.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
      discountAmount: null == discountAmount
          ? _value.discountAmount
          : discountAmount // ignore: cast_nullable_to_non_nullable
              as double,
      taxAmount: null == taxAmount
          ? _value.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      paidAmount: null == paidAmount
          ? _value.paidAmount
          : paidAmount // ignore: cast_nullable_to_non_nullable
              as double,
      changeAmount: null == changeAmount
          ? _value.changeAmount
          : changeAmount // ignore: cast_nullable_to_non_nullable
              as double,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<TransactionItemResponseModel>,
      cashier: freezed == cashier
          ? _value.cashier
          : cashier // ignore: cast_nullable_to_non_nullable
              as CashierModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionResponseModelImpl implements _TransactionResponseModel {
  const _$TransactionResponseModelImpl(
      {required this.id,
      required this.invoiceNo,
      @_DoubleConverter() required this.subtotal,
      @_DoubleConverter() this.discountAmount = 0.0,
      @_DoubleConverter() this.taxAmount = 0.0,
      @_DoubleConverter() required this.totalAmount,
      @_DoubleConverter() required this.paidAmount,
      @_DoubleConverter() this.changeAmount = 0.0,
      required this.paymentMethod,
      required this.status,
      this.notes,
      required this.createdAt,
      final List<TransactionItemResponseModel> items = const [],
      this.cashier})
      : _items = items;

  factory _$TransactionResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionResponseModelImplFromJson(json);

  @override
  final String id;
  @override
  final String invoiceNo;
  @override
  @_DoubleConverter()
  final double subtotal;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double discountAmount;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double taxAmount;
  @override
  @_DoubleConverter()
  final double totalAmount;
  @override
  @_DoubleConverter()
  final double paidAmount;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double changeAmount;
  @override
  final String paymentMethod;
  @override
  final String status;
  @override
  final String? notes;
  @override
  final String createdAt;
  final List<TransactionItemResponseModel> _items;
  @override
  @JsonKey()
  List<TransactionItemResponseModel> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final CashierModel? cashier;

  @override
  String toString() {
    return 'TransactionResponseModel(id: $id, invoiceNo: $invoiceNo, subtotal: $subtotal, discountAmount: $discountAmount, taxAmount: $taxAmount, totalAmount: $totalAmount, paidAmount: $paidAmount, changeAmount: $changeAmount, paymentMethod: $paymentMethod, status: $status, notes: $notes, createdAt: $createdAt, items: $items, cashier: $cashier)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionResponseModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.invoiceNo, invoiceNo) ||
                other.invoiceNo == invoiceNo) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.paidAmount, paidAmount) ||
                other.paidAmount == paidAmount) &&
            (identical(other.changeAmount, changeAmount) ||
                other.changeAmount == changeAmount) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.cashier, cashier) || other.cashier == cashier));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      invoiceNo,
      subtotal,
      discountAmount,
      taxAmount,
      totalAmount,
      paidAmount,
      changeAmount,
      paymentMethod,
      status,
      notes,
      createdAt,
      const DeepCollectionEquality().hash(_items),
      cashier);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionResponseModelImplCopyWith<_$TransactionResponseModelImpl>
      get copyWith => __$$TransactionResponseModelImplCopyWithImpl<
          _$TransactionResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionResponseModelImplToJson(
      this,
    );
  }
}

abstract class _TransactionResponseModel implements TransactionResponseModel {
  const factory _TransactionResponseModel(
      {required final String id,
      required final String invoiceNo,
      @_DoubleConverter() required final double subtotal,
      @_DoubleConverter() final double discountAmount,
      @_DoubleConverter() final double taxAmount,
      @_DoubleConverter() required final double totalAmount,
      @_DoubleConverter() required final double paidAmount,
      @_DoubleConverter() final double changeAmount,
      required final String paymentMethod,
      required final String status,
      final String? notes,
      required final String createdAt,
      final List<TransactionItemResponseModel> items,
      final CashierModel? cashier}) = _$TransactionResponseModelImpl;

  factory _TransactionResponseModel.fromJson(Map<String, dynamic> json) =
      _$TransactionResponseModelImpl.fromJson;

  @override
  String get id;
  @override
  String get invoiceNo;
  @override
  @_DoubleConverter()
  double get subtotal;
  @override
  @_DoubleConverter()
  double get discountAmount;
  @override
  @_DoubleConverter()
  double get taxAmount;
  @override
  @_DoubleConverter()
  double get totalAmount;
  @override
  @_DoubleConverter()
  double get paidAmount;
  @override
  @_DoubleConverter()
  double get changeAmount;
  @override
  String get paymentMethod;
  @override
  String get status;
  @override
  String? get notes;
  @override
  String get createdAt;
  @override
  List<TransactionItemResponseModel> get items;
  @override
  CashierModel? get cashier;
  @override
  @JsonKey(ignore: true)
  _$$TransactionResponseModelImplCopyWith<_$TransactionResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

TransactionItemResponseModel _$TransactionItemResponseModelFromJson(
    Map<String, dynamic> json) {
  return _TransactionItemResponseModel.fromJson(json);
}

/// @nodoc
mixin _$TransactionItemResponseModel {
  String get id => throw _privateConstructorUsedError;
  String get productName => throw _privateConstructorUsedError;
  String get productSku => throw _privateConstructorUsedError;
  int get qty => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get unitPrice => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get discount => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get subtotal => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TransactionItemResponseModelCopyWith<TransactionItemResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionItemResponseModelCopyWith<$Res> {
  factory $TransactionItemResponseModelCopyWith(
          TransactionItemResponseModel value,
          $Res Function(TransactionItemResponseModel) then) =
      _$TransactionItemResponseModelCopyWithImpl<$Res,
          TransactionItemResponseModel>;
  @useResult
  $Res call(
      {String id,
      String productName,
      String productSku,
      int qty,
      @_DoubleConverter() double unitPrice,
      @_DoubleConverter() double discount,
      @_DoubleConverter() double subtotal});
}

/// @nodoc
class _$TransactionItemResponseModelCopyWithImpl<$Res,
        $Val extends TransactionItemResponseModel>
    implements $TransactionItemResponseModelCopyWith<$Res> {
  _$TransactionItemResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? productName = null,
    Object? productSku = null,
    Object? qty = null,
    Object? unitPrice = null,
    Object? discount = null,
    Object? subtotal = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      productName: null == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      productSku: null == productSku
          ? _value.productSku
          : productSku // ignore: cast_nullable_to_non_nullable
              as String,
      qty: null == qty
          ? _value.qty
          : qty // ignore: cast_nullable_to_non_nullable
              as int,
      unitPrice: null == unitPrice
          ? _value.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as double,
      discount: null == discount
          ? _value.discount
          : discount // ignore: cast_nullable_to_non_nullable
              as double,
      subtotal: null == subtotal
          ? _value.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TransactionItemResponseModelImplCopyWith<$Res>
    implements $TransactionItemResponseModelCopyWith<$Res> {
  factory _$$TransactionItemResponseModelImplCopyWith(
          _$TransactionItemResponseModelImpl value,
          $Res Function(_$TransactionItemResponseModelImpl) then) =
      __$$TransactionItemResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String productName,
      String productSku,
      int qty,
      @_DoubleConverter() double unitPrice,
      @_DoubleConverter() double discount,
      @_DoubleConverter() double subtotal});
}

/// @nodoc
class __$$TransactionItemResponseModelImplCopyWithImpl<$Res>
    extends _$TransactionItemResponseModelCopyWithImpl<$Res,
        _$TransactionItemResponseModelImpl>
    implements _$$TransactionItemResponseModelImplCopyWith<$Res> {
  __$$TransactionItemResponseModelImplCopyWithImpl(
      _$TransactionItemResponseModelImpl _value,
      $Res Function(_$TransactionItemResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? productName = null,
    Object? productSku = null,
    Object? qty = null,
    Object? unitPrice = null,
    Object? discount = null,
    Object? subtotal = null,
  }) {
    return _then(_$TransactionItemResponseModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      productName: null == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      productSku: null == productSku
          ? _value.productSku
          : productSku // ignore: cast_nullable_to_non_nullable
              as String,
      qty: null == qty
          ? _value.qty
          : qty // ignore: cast_nullable_to_non_nullable
              as int,
      unitPrice: null == unitPrice
          ? _value.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as double,
      discount: null == discount
          ? _value.discount
          : discount // ignore: cast_nullable_to_non_nullable
              as double,
      subtotal: null == subtotal
          ? _value.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionItemResponseModelImpl
    implements _TransactionItemResponseModel {
  const _$TransactionItemResponseModelImpl(
      {required this.id,
      required this.productName,
      required this.productSku,
      required this.qty,
      @_DoubleConverter() required this.unitPrice,
      @_DoubleConverter() this.discount = 0.0,
      @_DoubleConverter() required this.subtotal});

  factory _$TransactionItemResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$TransactionItemResponseModelImplFromJson(json);

  @override
  final String id;
  @override
  final String productName;
  @override
  final String productSku;
  @override
  final int qty;
  @override
  @_DoubleConverter()
  final double unitPrice;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double discount;
  @override
  @_DoubleConverter()
  final double subtotal;

  @override
  String toString() {
    return 'TransactionItemResponseModel(id: $id, productName: $productName, productSku: $productSku, qty: $qty, unitPrice: $unitPrice, discount: $discount, subtotal: $subtotal)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionItemResponseModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.productSku, productSku) ||
                other.productSku == productSku) &&
            (identical(other.qty, qty) || other.qty == qty) &&
            (identical(other.unitPrice, unitPrice) ||
                other.unitPrice == unitPrice) &&
            (identical(other.discount, discount) ||
                other.discount == discount) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, productName, productSku, qty,
      unitPrice, discount, subtotal);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionItemResponseModelImplCopyWith<
          _$TransactionItemResponseModelImpl>
      get copyWith => __$$TransactionItemResponseModelImplCopyWithImpl<
          _$TransactionItemResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionItemResponseModelImplToJson(
      this,
    );
  }
}

abstract class _TransactionItemResponseModel
    implements TransactionItemResponseModel {
  const factory _TransactionItemResponseModel(
          {required final String id,
          required final String productName,
          required final String productSku,
          required final int qty,
          @_DoubleConverter() required final double unitPrice,
          @_DoubleConverter() final double discount,
          @_DoubleConverter() required final double subtotal}) =
      _$TransactionItemResponseModelImpl;

  factory _TransactionItemResponseModel.fromJson(Map<String, dynamic> json) =
      _$TransactionItemResponseModelImpl.fromJson;

  @override
  String get id;
  @override
  String get productName;
  @override
  String get productSku;
  @override
  int get qty;
  @override
  @_DoubleConverter()
  double get unitPrice;
  @override
  @_DoubleConverter()
  double get discount;
  @override
  @_DoubleConverter()
  double get subtotal;
  @override
  @JsonKey(ignore: true)
  _$$TransactionItemResponseModelImplCopyWith<
          _$TransactionItemResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CashierModel _$CashierModelFromJson(Map<String, dynamic> json) {
  return _CashierModel.fromJson(json);
}

/// @nodoc
mixin _$CashierModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get username => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CashierModelCopyWith<CashierModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CashierModelCopyWith<$Res> {
  factory $CashierModelCopyWith(
          CashierModel value, $Res Function(CashierModel) then) =
      _$CashierModelCopyWithImpl<$Res, CashierModel>;
  @useResult
  $Res call({String id, String name, String username});
}

/// @nodoc
class _$CashierModelCopyWithImpl<$Res, $Val extends CashierModel>
    implements $CashierModelCopyWith<$Res> {
  _$CashierModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? username = null,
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
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CashierModelImplCopyWith<$Res>
    implements $CashierModelCopyWith<$Res> {
  factory _$$CashierModelImplCopyWith(
          _$CashierModelImpl value, $Res Function(_$CashierModelImpl) then) =
      __$$CashierModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, String username});
}

/// @nodoc
class __$$CashierModelImplCopyWithImpl<$Res>
    extends _$CashierModelCopyWithImpl<$Res, _$CashierModelImpl>
    implements _$$CashierModelImplCopyWith<$Res> {
  __$$CashierModelImplCopyWithImpl(
      _$CashierModelImpl _value, $Res Function(_$CashierModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? username = null,
  }) {
    return _then(_$CashierModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CashierModelImpl implements _CashierModel {
  const _$CashierModelImpl(
      {required this.id, required this.name, required this.username});

  factory _$CashierModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CashierModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String username;

  @override
  String toString() {
    return 'CashierModel(id: $id, name: $name, username: $username)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CashierModelImpl &&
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
  _$$CashierModelImplCopyWith<_$CashierModelImpl> get copyWith =>
      __$$CashierModelImplCopyWithImpl<_$CashierModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CashierModelImplToJson(
      this,
    );
  }
}

abstract class _CashierModel implements CashierModel {
  const factory _CashierModel(
      {required final String id,
      required final String name,
      required final String username}) = _$CashierModelImpl;

  factory _CashierModel.fromJson(Map<String, dynamic> json) =
      _$CashierModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get username;
  @override
  @JsonKey(ignore: true)
  _$$CashierModelImplCopyWith<_$CashierModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
