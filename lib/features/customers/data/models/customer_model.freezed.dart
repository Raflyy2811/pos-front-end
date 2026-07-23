// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CustomerModel _$CustomerModelFromJson(Map<String, dynamic> json) {
  return _CustomerModel.fromJson(json);
}

/// @nodoc
mixin _$CustomerModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  int get points => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get totalSpent => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  int? get transactionCount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CustomerModelCopyWith<CustomerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomerModelCopyWith<$Res> {
  factory $CustomerModelCopyWith(
          CustomerModel value, $Res Function(CustomerModel) then) =
      _$CustomerModelCopyWithImpl<$Res, CustomerModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      String? phone,
      String? email,
      String? address,
      int points,
      @_DoubleConverter() double totalSpent,
      bool isActive,
      String? createdAt,
      int? transactionCount});
}

/// @nodoc
class _$CustomerModelCopyWithImpl<$Res, $Val extends CustomerModel>
    implements $CustomerModelCopyWith<$Res> {
  _$CustomerModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? phone = freezed,
    Object? email = freezed,
    Object? address = freezed,
    Object? points = null,
    Object? totalSpent = null,
    Object? isActive = null,
    Object? createdAt = freezed,
    Object? transactionCount = freezed,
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
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      points: null == points
          ? _value.points
          : points // ignore: cast_nullable_to_non_nullable
              as int,
      totalSpent: null == totalSpent
          ? _value.totalSpent
          : totalSpent // ignore: cast_nullable_to_non_nullable
              as double,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionCount: freezed == transactionCount
          ? _value.transactionCount
          : transactionCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CustomerModelImplCopyWith<$Res>
    implements $CustomerModelCopyWith<$Res> {
  factory _$$CustomerModelImplCopyWith(
          _$CustomerModelImpl value, $Res Function(_$CustomerModelImpl) then) =
      __$$CustomerModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String? phone,
      String? email,
      String? address,
      int points,
      @_DoubleConverter() double totalSpent,
      bool isActive,
      String? createdAt,
      int? transactionCount});
}

/// @nodoc
class __$$CustomerModelImplCopyWithImpl<$Res>
    extends _$CustomerModelCopyWithImpl<$Res, _$CustomerModelImpl>
    implements _$$CustomerModelImplCopyWith<$Res> {
  __$$CustomerModelImplCopyWithImpl(
      _$CustomerModelImpl _value, $Res Function(_$CustomerModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? phone = freezed,
    Object? email = freezed,
    Object? address = freezed,
    Object? points = null,
    Object? totalSpent = null,
    Object? isActive = null,
    Object? createdAt = freezed,
    Object? transactionCount = freezed,
  }) {
    return _then(_$CustomerModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      points: null == points
          ? _value.points
          : points // ignore: cast_nullable_to_non_nullable
              as int,
      totalSpent: null == totalSpent
          ? _value.totalSpent
          : totalSpent // ignore: cast_nullable_to_non_nullable
              as double,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionCount: freezed == transactionCount
          ? _value.transactionCount
          : transactionCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CustomerModelImpl implements _CustomerModel {
  const _$CustomerModelImpl(
      {required this.id,
      required this.name,
      this.phone,
      this.email,
      this.address,
      this.points = 0,
      @_DoubleConverter() this.totalSpent = 0.0,
      this.isActive = true,
      this.createdAt,
      this.transactionCount});

  factory _$CustomerModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomerModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? phone;
  @override
  final String? email;
  @override
  final String? address;
  @override
  @JsonKey()
  final int points;
  @override
  @JsonKey()
  @_DoubleConverter()
  final double totalSpent;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final String? createdAt;
  @override
  final int? transactionCount;

  @override
  String toString() {
    return 'CustomerModel(id: $id, name: $name, phone: $phone, email: $email, address: $address, points: $points, totalSpent: $totalSpent, isActive: $isActive, createdAt: $createdAt, transactionCount: $transactionCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomerModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.points, points) || other.points == points) &&
            (identical(other.totalSpent, totalSpent) ||
                other.totalSpent == totalSpent) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.transactionCount, transactionCount) ||
                other.transactionCount == transactionCount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, phone, email, address,
      points, totalSpent, isActive, createdAt, transactionCount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomerModelImplCopyWith<_$CustomerModelImpl> get copyWith =>
      __$$CustomerModelImplCopyWithImpl<_$CustomerModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CustomerModelImplToJson(
      this,
    );
  }
}

abstract class _CustomerModel implements CustomerModel {
  const factory _CustomerModel(
      {required final String id,
      required final String name,
      final String? phone,
      final String? email,
      final String? address,
      final int points,
      @_DoubleConverter() final double totalSpent,
      final bool isActive,
      final String? createdAt,
      final int? transactionCount}) = _$CustomerModelImpl;

  factory _CustomerModel.fromJson(Map<String, dynamic> json) =
      _$CustomerModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get phone;
  @override
  String? get email;
  @override
  String? get address;
  @override
  int get points;
  @override
  @_DoubleConverter()
  double get totalSpent;
  @override
  bool get isActive;
  @override
  String? get createdAt;
  @override
  int? get transactionCount;
  @override
  @JsonKey(ignore: true)
  _$$CustomerModelImplCopyWith<_$CustomerModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CustomerListResponse _$CustomerListResponseFromJson(Map<String, dynamic> json) {
  return _CustomerListResponse.fromJson(json);
}

/// @nodoc
mixin _$CustomerListResponse {
  List<CustomerModel> get data => throw _privateConstructorUsedError;
  CustomerMeta get meta => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CustomerListResponseCopyWith<CustomerListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomerListResponseCopyWith<$Res> {
  factory $CustomerListResponseCopyWith(CustomerListResponse value,
          $Res Function(CustomerListResponse) then) =
      _$CustomerListResponseCopyWithImpl<$Res, CustomerListResponse>;
  @useResult
  $Res call({List<CustomerModel> data, CustomerMeta meta});

  $CustomerMetaCopyWith<$Res> get meta;
}

/// @nodoc
class _$CustomerListResponseCopyWithImpl<$Res,
        $Val extends CustomerListResponse>
    implements $CustomerListResponseCopyWith<$Res> {
  _$CustomerListResponseCopyWithImpl(this._value, this._then);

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
              as List<CustomerModel>,
      meta: null == meta
          ? _value.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as CustomerMeta,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CustomerMetaCopyWith<$Res> get meta {
    return $CustomerMetaCopyWith<$Res>(_value.meta, (value) {
      return _then(_value.copyWith(meta: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CustomerListResponseImplCopyWith<$Res>
    implements $CustomerListResponseCopyWith<$Res> {
  factory _$$CustomerListResponseImplCopyWith(_$CustomerListResponseImpl value,
          $Res Function(_$CustomerListResponseImpl) then) =
      __$$CustomerListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<CustomerModel> data, CustomerMeta meta});

  @override
  $CustomerMetaCopyWith<$Res> get meta;
}

/// @nodoc
class __$$CustomerListResponseImplCopyWithImpl<$Res>
    extends _$CustomerListResponseCopyWithImpl<$Res, _$CustomerListResponseImpl>
    implements _$$CustomerListResponseImplCopyWith<$Res> {
  __$$CustomerListResponseImplCopyWithImpl(_$CustomerListResponseImpl _value,
      $Res Function(_$CustomerListResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? meta = null,
  }) {
    return _then(_$CustomerListResponseImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<CustomerModel>,
      meta: null == meta
          ? _value.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as CustomerMeta,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CustomerListResponseImpl implements _CustomerListResponse {
  const _$CustomerListResponseImpl(
      {required final List<CustomerModel> data, required this.meta})
      : _data = data;

  factory _$CustomerListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomerListResponseImplFromJson(json);

  final List<CustomerModel> _data;
  @override
  List<CustomerModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final CustomerMeta meta;

  @override
  String toString() {
    return 'CustomerListResponse(data: $data, meta: $meta)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomerListResponseImpl &&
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
  _$$CustomerListResponseImplCopyWith<_$CustomerListResponseImpl>
      get copyWith =>
          __$$CustomerListResponseImplCopyWithImpl<_$CustomerListResponseImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CustomerListResponseImplToJson(
      this,
    );
  }
}

abstract class _CustomerListResponse implements CustomerListResponse {
  const factory _CustomerListResponse(
      {required final List<CustomerModel> data,
      required final CustomerMeta meta}) = _$CustomerListResponseImpl;

  factory _CustomerListResponse.fromJson(Map<String, dynamic> json) =
      _$CustomerListResponseImpl.fromJson;

  @override
  List<CustomerModel> get data;
  @override
  CustomerMeta get meta;
  @override
  @JsonKey(ignore: true)
  _$$CustomerListResponseImplCopyWith<_$CustomerListResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CustomerMeta _$CustomerMetaFromJson(Map<String, dynamic> json) {
  return _CustomerMeta.fromJson(json);
}

/// @nodoc
mixin _$CustomerMeta {
  int get total => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get limit => throw _privateConstructorUsedError;
  int get totalPages => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CustomerMetaCopyWith<CustomerMeta> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomerMetaCopyWith<$Res> {
  factory $CustomerMetaCopyWith(
          CustomerMeta value, $Res Function(CustomerMeta) then) =
      _$CustomerMetaCopyWithImpl<$Res, CustomerMeta>;
  @useResult
  $Res call({int total, int page, int limit, int totalPages});
}

/// @nodoc
class _$CustomerMetaCopyWithImpl<$Res, $Val extends CustomerMeta>
    implements $CustomerMetaCopyWith<$Res> {
  _$CustomerMetaCopyWithImpl(this._value, this._then);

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
abstract class _$$CustomerMetaImplCopyWith<$Res>
    implements $CustomerMetaCopyWith<$Res> {
  factory _$$CustomerMetaImplCopyWith(
          _$CustomerMetaImpl value, $Res Function(_$CustomerMetaImpl) then) =
      __$$CustomerMetaImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int total, int page, int limit, int totalPages});
}

/// @nodoc
class __$$CustomerMetaImplCopyWithImpl<$Res>
    extends _$CustomerMetaCopyWithImpl<$Res, _$CustomerMetaImpl>
    implements _$$CustomerMetaImplCopyWith<$Res> {
  __$$CustomerMetaImplCopyWithImpl(
      _$CustomerMetaImpl _value, $Res Function(_$CustomerMetaImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? total = null,
    Object? page = null,
    Object? limit = null,
    Object? totalPages = null,
  }) {
    return _then(_$CustomerMetaImpl(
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
class _$CustomerMetaImpl implements _CustomerMeta {
  const _$CustomerMetaImpl(
      {required this.total,
      required this.page,
      required this.limit,
      required this.totalPages});

  factory _$CustomerMetaImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomerMetaImplFromJson(json);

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
    return 'CustomerMeta(total: $total, page: $page, limit: $limit, totalPages: $totalPages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomerMetaImpl &&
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
  _$$CustomerMetaImplCopyWith<_$CustomerMetaImpl> get copyWith =>
      __$$CustomerMetaImplCopyWithImpl<_$CustomerMetaImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CustomerMetaImplToJson(
      this,
    );
  }
}

abstract class _CustomerMeta implements CustomerMeta {
  const factory _CustomerMeta(
      {required final int total,
      required final int page,
      required final int limit,
      required final int totalPages}) = _$CustomerMetaImpl;

  factory _CustomerMeta.fromJson(Map<String, dynamic> json) =
      _$CustomerMetaImpl.fromJson;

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
  _$$CustomerMetaImplCopyWith<_$CustomerMetaImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CustomerTransactionModel _$CustomerTransactionModelFromJson(
    Map<String, dynamic> json) {
  return _CustomerTransactionModel.fromJson(json);
}

/// @nodoc
mixin _$CustomerTransactionModel {
  String get id => throw _privateConstructorUsedError;
  String get invoiceNo => throw _privateConstructorUsedError;
  @_DoubleConverter()
  double get totalAmount => throw _privateConstructorUsedError;
  String get paymentMethod => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  int? get itemCount => throw _privateConstructorUsedError;
  CashierInfoModel? get cashier => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CustomerTransactionModelCopyWith<CustomerTransactionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomerTransactionModelCopyWith<$Res> {
  factory $CustomerTransactionModelCopyWith(CustomerTransactionModel value,
          $Res Function(CustomerTransactionModel) then) =
      _$CustomerTransactionModelCopyWithImpl<$Res, CustomerTransactionModel>;
  @useResult
  $Res call(
      {String id,
      String invoiceNo,
      @_DoubleConverter() double totalAmount,
      String paymentMethod,
      String status,
      String createdAt,
      int? itemCount,
      CashierInfoModel? cashier});

  $CashierInfoModelCopyWith<$Res>? get cashier;
}

/// @nodoc
class _$CustomerTransactionModelCopyWithImpl<$Res,
        $Val extends CustomerTransactionModel>
    implements $CustomerTransactionModelCopyWith<$Res> {
  _$CustomerTransactionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? invoiceNo = null,
    Object? totalAmount = null,
    Object? paymentMethod = null,
    Object? status = null,
    Object? createdAt = null,
    Object? itemCount = freezed,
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
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      itemCount: freezed == itemCount
          ? _value.itemCount
          : itemCount // ignore: cast_nullable_to_non_nullable
              as int?,
      cashier: freezed == cashier
          ? _value.cashier
          : cashier // ignore: cast_nullable_to_non_nullable
              as CashierInfoModel?,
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
abstract class _$$CustomerTransactionModelImplCopyWith<$Res>
    implements $CustomerTransactionModelCopyWith<$Res> {
  factory _$$CustomerTransactionModelImplCopyWith(
          _$CustomerTransactionModelImpl value,
          $Res Function(_$CustomerTransactionModelImpl) then) =
      __$$CustomerTransactionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String invoiceNo,
      @_DoubleConverter() double totalAmount,
      String paymentMethod,
      String status,
      String createdAt,
      int? itemCount,
      CashierInfoModel? cashier});

  @override
  $CashierInfoModelCopyWith<$Res>? get cashier;
}

/// @nodoc
class __$$CustomerTransactionModelImplCopyWithImpl<$Res>
    extends _$CustomerTransactionModelCopyWithImpl<$Res,
        _$CustomerTransactionModelImpl>
    implements _$$CustomerTransactionModelImplCopyWith<$Res> {
  __$$CustomerTransactionModelImplCopyWithImpl(
      _$CustomerTransactionModelImpl _value,
      $Res Function(_$CustomerTransactionModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? invoiceNo = null,
    Object? totalAmount = null,
    Object? paymentMethod = null,
    Object? status = null,
    Object? createdAt = null,
    Object? itemCount = freezed,
    Object? cashier = freezed,
  }) {
    return _then(_$CustomerTransactionModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      invoiceNo: null == invoiceNo
          ? _value.invoiceNo
          : invoiceNo // ignore: cast_nullable_to_non_nullable
              as String,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      itemCount: freezed == itemCount
          ? _value.itemCount
          : itemCount // ignore: cast_nullable_to_non_nullable
              as int?,
      cashier: freezed == cashier
          ? _value.cashier
          : cashier // ignore: cast_nullable_to_non_nullable
              as CashierInfoModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CustomerTransactionModelImpl implements _CustomerTransactionModel {
  const _$CustomerTransactionModelImpl(
      {required this.id,
      required this.invoiceNo,
      @_DoubleConverter() required this.totalAmount,
      required this.paymentMethod,
      required this.status,
      required this.createdAt,
      this.itemCount,
      this.cashier});

  factory _$CustomerTransactionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomerTransactionModelImplFromJson(json);

  @override
  final String id;
  @override
  final String invoiceNo;
  @override
  @_DoubleConverter()
  final double totalAmount;
  @override
  final String paymentMethod;
  @override
  final String status;
  @override
  final String createdAt;
  @override
  final int? itemCount;
  @override
  final CashierInfoModel? cashier;

  @override
  String toString() {
    return 'CustomerTransactionModel(id: $id, invoiceNo: $invoiceNo, totalAmount: $totalAmount, paymentMethod: $paymentMethod, status: $status, createdAt: $createdAt, itemCount: $itemCount, cashier: $cashier)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomerTransactionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.invoiceNo, invoiceNo) ||
                other.invoiceNo == invoiceNo) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.itemCount, itemCount) ||
                other.itemCount == itemCount) &&
            (identical(other.cashier, cashier) || other.cashier == cashier));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, invoiceNo, totalAmount,
      paymentMethod, status, createdAt, itemCount, cashier);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomerTransactionModelImplCopyWith<_$CustomerTransactionModelImpl>
      get copyWith => __$$CustomerTransactionModelImplCopyWithImpl<
          _$CustomerTransactionModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CustomerTransactionModelImplToJson(
      this,
    );
  }
}

abstract class _CustomerTransactionModel implements CustomerTransactionModel {
  const factory _CustomerTransactionModel(
      {required final String id,
      required final String invoiceNo,
      @_DoubleConverter() required final double totalAmount,
      required final String paymentMethod,
      required final String status,
      required final String createdAt,
      final int? itemCount,
      final CashierInfoModel? cashier}) = _$CustomerTransactionModelImpl;

  factory _CustomerTransactionModel.fromJson(Map<String, dynamic> json) =
      _$CustomerTransactionModelImpl.fromJson;

  @override
  String get id;
  @override
  String get invoiceNo;
  @override
  @_DoubleConverter()
  double get totalAmount;
  @override
  String get paymentMethod;
  @override
  String get status;
  @override
  String get createdAt;
  @override
  int? get itemCount;
  @override
  CashierInfoModel? get cashier;
  @override
  @JsonKey(ignore: true)
  _$$CustomerTransactionModelImplCopyWith<_$CustomerTransactionModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CashierInfoModel _$CashierInfoModelFromJson(Map<String, dynamic> json) {
  return _CashierInfoModel.fromJson(json);
}

/// @nodoc
mixin _$CashierInfoModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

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
  $Res call({String id, String name});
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
abstract class _$$CashierInfoModelImplCopyWith<$Res>
    implements $CashierInfoModelCopyWith<$Res> {
  factory _$$CashierInfoModelImplCopyWith(_$CashierInfoModelImpl value,
          $Res Function(_$CashierInfoModelImpl) then) =
      __$$CashierInfoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name});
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
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$CashierInfoModelImpl(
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
class _$CashierInfoModelImpl implements _CashierInfoModel {
  const _$CashierInfoModelImpl({required this.id, required this.name});

  factory _$CashierInfoModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CashierInfoModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;

  @override
  String toString() {
    return 'CashierInfoModel(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CashierInfoModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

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
      {required final String id,
      required final String name}) = _$CashierInfoModelImpl;

  factory _CashierInfoModel.fromJson(Map<String, dynamic> json) =
      _$CashierInfoModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$CashierInfoModelImplCopyWith<_$CashierInfoModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
