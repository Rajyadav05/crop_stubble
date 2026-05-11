// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TransactionModel _$TransactionModelFromJson(Map<String, dynamic> json) {
  return _TransactionModel.fromJson(json);
}

/// @nodoc
mixin _$TransactionModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_id')
  String get orderId => throw _privateConstructorUsedError;
  @JsonKey(name: 'farmer_id')
  String get farmerId => throw _privateConstructorUsedError;
  @JsonKey(name: 'buyer_id')
  String get buyerId => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'platform_fee')
  double get platformFee => throw _privateConstructorUsedError;
  @JsonKey(name: 'logistics_fee')
  double get logisticsFee => throw _privateConstructorUsedError;
  @JsonKey(name: 'net_farmer_earning')
  double get netFarmerEarning => throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_mode')
  PaymentMode get paymentMode => throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_status')
  PaymentStatus get paymentStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'settlement_reference')
  String? get settlementReference => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this TransactionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionModelCopyWith<TransactionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionModelCopyWith<$Res> {
  factory $TransactionModelCopyWith(
          TransactionModel value, $Res Function(TransactionModel) then) =
      _$TransactionModelCopyWithImpl<$Res, TransactionModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'order_id') String orderId,
      @JsonKey(name: 'farmer_id') String farmerId,
      @JsonKey(name: 'buyer_id') String buyerId,
      double amount,
      @JsonKey(name: 'platform_fee') double platformFee,
      @JsonKey(name: 'logistics_fee') double logisticsFee,
      @JsonKey(name: 'net_farmer_earning') double netFarmerEarning,
      @JsonKey(name: 'payment_mode') PaymentMode paymentMode,
      @JsonKey(name: 'payment_status') PaymentStatus paymentStatus,
      @JsonKey(name: 'settlement_reference') String? settlementReference,
      String? notes,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class _$TransactionModelCopyWithImpl<$Res, $Val extends TransactionModel>
    implements $TransactionModelCopyWith<$Res> {
  _$TransactionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? orderId = null,
    Object? farmerId = null,
    Object? buyerId = null,
    Object? amount = null,
    Object? platformFee = null,
    Object? logisticsFee = null,
    Object? netFarmerEarning = null,
    Object? paymentMode = null,
    Object? paymentStatus = null,
    Object? settlementReference = freezed,
    Object? notes = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      farmerId: null == farmerId
          ? _value.farmerId
          : farmerId // ignore: cast_nullable_to_non_nullable
              as String,
      buyerId: null == buyerId
          ? _value.buyerId
          : buyerId // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      platformFee: null == platformFee
          ? _value.platformFee
          : platformFee // ignore: cast_nullable_to_non_nullable
              as double,
      logisticsFee: null == logisticsFee
          ? _value.logisticsFee
          : logisticsFee // ignore: cast_nullable_to_non_nullable
              as double,
      netFarmerEarning: null == netFarmerEarning
          ? _value.netFarmerEarning
          : netFarmerEarning // ignore: cast_nullable_to_non_nullable
              as double,
      paymentMode: null == paymentMode
          ? _value.paymentMode
          : paymentMode // ignore: cast_nullable_to_non_nullable
              as PaymentMode,
      paymentStatus: null == paymentStatus
          ? _value.paymentStatus
          : paymentStatus // ignore: cast_nullable_to_non_nullable
              as PaymentStatus,
      settlementReference: freezed == settlementReference
          ? _value.settlementReference
          : settlementReference // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TransactionModelImplCopyWith<$Res>
    implements $TransactionModelCopyWith<$Res> {
  factory _$$TransactionModelImplCopyWith(_$TransactionModelImpl value,
          $Res Function(_$TransactionModelImpl) then) =
      __$$TransactionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'order_id') String orderId,
      @JsonKey(name: 'farmer_id') String farmerId,
      @JsonKey(name: 'buyer_id') String buyerId,
      double amount,
      @JsonKey(name: 'platform_fee') double platformFee,
      @JsonKey(name: 'logistics_fee') double logisticsFee,
      @JsonKey(name: 'net_farmer_earning') double netFarmerEarning,
      @JsonKey(name: 'payment_mode') PaymentMode paymentMode,
      @JsonKey(name: 'payment_status') PaymentStatus paymentStatus,
      @JsonKey(name: 'settlement_reference') String? settlementReference,
      String? notes,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class __$$TransactionModelImplCopyWithImpl<$Res>
    extends _$TransactionModelCopyWithImpl<$Res, _$TransactionModelImpl>
    implements _$$TransactionModelImplCopyWith<$Res> {
  __$$TransactionModelImplCopyWithImpl(_$TransactionModelImpl _value,
      $Res Function(_$TransactionModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? orderId = null,
    Object? farmerId = null,
    Object? buyerId = null,
    Object? amount = null,
    Object? platformFee = null,
    Object? logisticsFee = null,
    Object? netFarmerEarning = null,
    Object? paymentMode = null,
    Object? paymentStatus = null,
    Object? settlementReference = freezed,
    Object? notes = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$TransactionModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      farmerId: null == farmerId
          ? _value.farmerId
          : farmerId // ignore: cast_nullable_to_non_nullable
              as String,
      buyerId: null == buyerId
          ? _value.buyerId
          : buyerId // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      platformFee: null == platformFee
          ? _value.platformFee
          : platformFee // ignore: cast_nullable_to_non_nullable
              as double,
      logisticsFee: null == logisticsFee
          ? _value.logisticsFee
          : logisticsFee // ignore: cast_nullable_to_non_nullable
              as double,
      netFarmerEarning: null == netFarmerEarning
          ? _value.netFarmerEarning
          : netFarmerEarning // ignore: cast_nullable_to_non_nullable
              as double,
      paymentMode: null == paymentMode
          ? _value.paymentMode
          : paymentMode // ignore: cast_nullable_to_non_nullable
              as PaymentMode,
      paymentStatus: null == paymentStatus
          ? _value.paymentStatus
          : paymentStatus // ignore: cast_nullable_to_non_nullable
              as PaymentStatus,
      settlementReference: freezed == settlementReference
          ? _value.settlementReference
          : settlementReference // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionModelImpl implements _TransactionModel {
  const _$TransactionModelImpl(
      {required this.id,
      @JsonKey(name: 'order_id') required this.orderId,
      @JsonKey(name: 'farmer_id') required this.farmerId,
      @JsonKey(name: 'buyer_id') required this.buyerId,
      required this.amount,
      @JsonKey(name: 'platform_fee') required this.platformFee,
      @JsonKey(name: 'logistics_fee') required this.logisticsFee,
      @JsonKey(name: 'net_farmer_earning') required this.netFarmerEarning,
      @JsonKey(name: 'payment_mode') required this.paymentMode,
      @JsonKey(name: 'payment_status') required this.paymentStatus,
      @JsonKey(name: 'settlement_reference') this.settlementReference,
      this.notes,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt});

  factory _$TransactionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'order_id')
  final String orderId;
  @override
  @JsonKey(name: 'farmer_id')
  final String farmerId;
  @override
  @JsonKey(name: 'buyer_id')
  final String buyerId;
  @override
  final double amount;
  @override
  @JsonKey(name: 'platform_fee')
  final double platformFee;
  @override
  @JsonKey(name: 'logistics_fee')
  final double logisticsFee;
  @override
  @JsonKey(name: 'net_farmer_earning')
  final double netFarmerEarning;
  @override
  @JsonKey(name: 'payment_mode')
  final PaymentMode paymentMode;
  @override
  @JsonKey(name: 'payment_status')
  final PaymentStatus paymentStatus;
  @override
  @JsonKey(name: 'settlement_reference')
  final String? settlementReference;
  @override
  final String? notes;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  @override
  String toString() {
    return 'TransactionModel(id: $id, orderId: $orderId, farmerId: $farmerId, buyerId: $buyerId, amount: $amount, platformFee: $platformFee, logisticsFee: $logisticsFee, netFarmerEarning: $netFarmerEarning, paymentMode: $paymentMode, paymentStatus: $paymentStatus, settlementReference: $settlementReference, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.farmerId, farmerId) ||
                other.farmerId == farmerId) &&
            (identical(other.buyerId, buyerId) || other.buyerId == buyerId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.platformFee, platformFee) ||
                other.platformFee == platformFee) &&
            (identical(other.logisticsFee, logisticsFee) ||
                other.logisticsFee == logisticsFee) &&
            (identical(other.netFarmerEarning, netFarmerEarning) ||
                other.netFarmerEarning == netFarmerEarning) &&
            (identical(other.paymentMode, paymentMode) ||
                other.paymentMode == paymentMode) &&
            (identical(other.paymentStatus, paymentStatus) ||
                other.paymentStatus == paymentStatus) &&
            (identical(other.settlementReference, settlementReference) ||
                other.settlementReference == settlementReference) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      orderId,
      farmerId,
      buyerId,
      amount,
      platformFee,
      logisticsFee,
      netFarmerEarning,
      paymentMode,
      paymentStatus,
      settlementReference,
      notes,
      createdAt,
      updatedAt);

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionModelImplCopyWith<_$TransactionModelImpl> get copyWith =>
      __$$TransactionModelImplCopyWithImpl<_$TransactionModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionModelImplToJson(
      this,
    );
  }
}

abstract class _TransactionModel implements TransactionModel {
  const factory _TransactionModel(
      {required final String id,
      @JsonKey(name: 'order_id') required final String orderId,
      @JsonKey(name: 'farmer_id') required final String farmerId,
      @JsonKey(name: 'buyer_id') required final String buyerId,
      required final double amount,
      @JsonKey(name: 'platform_fee') required final double platformFee,
      @JsonKey(name: 'logistics_fee') required final double logisticsFee,
      @JsonKey(name: 'net_farmer_earning')
      required final double netFarmerEarning,
      @JsonKey(name: 'payment_mode') required final PaymentMode paymentMode,
      @JsonKey(name: 'payment_status')
      required final PaymentStatus paymentStatus,
      @JsonKey(name: 'settlement_reference') final String? settlementReference,
      final String? notes,
      @JsonKey(name: 'created_at') required final DateTime createdAt,
      @JsonKey(name: 'updated_at')
      required final DateTime updatedAt}) = _$TransactionModelImpl;

  factory _TransactionModel.fromJson(Map<String, dynamic> json) =
      _$TransactionModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'order_id')
  String get orderId;
  @override
  @JsonKey(name: 'farmer_id')
  String get farmerId;
  @override
  @JsonKey(name: 'buyer_id')
  String get buyerId;
  @override
  double get amount;
  @override
  @JsonKey(name: 'platform_fee')
  double get platformFee;
  @override
  @JsonKey(name: 'logistics_fee')
  double get logisticsFee;
  @override
  @JsonKey(name: 'net_farmer_earning')
  double get netFarmerEarning;
  @override
  @JsonKey(name: 'payment_mode')
  PaymentMode get paymentMode;
  @override
  @JsonKey(name: 'payment_status')
  PaymentStatus get paymentStatus;
  @override
  @JsonKey(name: 'settlement_reference')
  String? get settlementReference;
  @override
  String? get notes;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt;

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionModelImplCopyWith<_$TransactionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
