// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'logistics_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LogisticsModel _$LogisticsModelFromJson(Map<String, dynamic> json) {
  return _LogisticsModel.fromJson(json);
}

/// @nodoc
mixin _$LogisticsModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_id')
  String get orderId => throw _privateConstructorUsedError;
  @JsonKey(name: 'driver_name')
  String get driverName => throw _privateConstructorUsedError;
  @JsonKey(name: 'driver_phone')
  String get driverPhone => throw _privateConstructorUsedError;
  @JsonKey(name: 'vehicle_number')
  String get vehicleNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'vehicle_type')
  String get vehicleType => throw _privateConstructorUsedError;
  @JsonKey(name: 'pickup_date')
  DateTime get pickupDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'pickup_time')
  String get pickupTime => throw _privateConstructorUsedError;
  LogisticsStatus get status => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  @JsonKey(name: 'assigned_by')
  String? get assignedBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this LogisticsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LogisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LogisticsModelCopyWith<LogisticsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LogisticsModelCopyWith<$Res> {
  factory $LogisticsModelCopyWith(
          LogisticsModel value, $Res Function(LogisticsModel) then) =
      _$LogisticsModelCopyWithImpl<$Res, LogisticsModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'order_id') String orderId,
      @JsonKey(name: 'driver_name') String driverName,
      @JsonKey(name: 'driver_phone') String driverPhone,
      @JsonKey(name: 'vehicle_number') String vehicleNumber,
      @JsonKey(name: 'vehicle_type') String vehicleType,
      @JsonKey(name: 'pickup_date') DateTime pickupDate,
      @JsonKey(name: 'pickup_time') String pickupTime,
      LogisticsStatus status,
      String? notes,
      @JsonKey(name: 'assigned_by') String? assignedBy,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class _$LogisticsModelCopyWithImpl<$Res, $Val extends LogisticsModel>
    implements $LogisticsModelCopyWith<$Res> {
  _$LogisticsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LogisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? orderId = null,
    Object? driverName = null,
    Object? driverPhone = null,
    Object? vehicleNumber = null,
    Object? vehicleType = null,
    Object? pickupDate = null,
    Object? pickupTime = null,
    Object? status = null,
    Object? notes = freezed,
    Object? assignedBy = freezed,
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
      driverName: null == driverName
          ? _value.driverName
          : driverName // ignore: cast_nullable_to_non_nullable
              as String,
      driverPhone: null == driverPhone
          ? _value.driverPhone
          : driverPhone // ignore: cast_nullable_to_non_nullable
              as String,
      vehicleNumber: null == vehicleNumber
          ? _value.vehicleNumber
          : vehicleNumber // ignore: cast_nullable_to_non_nullable
              as String,
      vehicleType: null == vehicleType
          ? _value.vehicleType
          : vehicleType // ignore: cast_nullable_to_non_nullable
              as String,
      pickupDate: null == pickupDate
          ? _value.pickupDate
          : pickupDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      pickupTime: null == pickupTime
          ? _value.pickupTime
          : pickupTime // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as LogisticsStatus,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      assignedBy: freezed == assignedBy
          ? _value.assignedBy
          : assignedBy // ignore: cast_nullable_to_non_nullable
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
abstract class _$$LogisticsModelImplCopyWith<$Res>
    implements $LogisticsModelCopyWith<$Res> {
  factory _$$LogisticsModelImplCopyWith(_$LogisticsModelImpl value,
          $Res Function(_$LogisticsModelImpl) then) =
      __$$LogisticsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'order_id') String orderId,
      @JsonKey(name: 'driver_name') String driverName,
      @JsonKey(name: 'driver_phone') String driverPhone,
      @JsonKey(name: 'vehicle_number') String vehicleNumber,
      @JsonKey(name: 'vehicle_type') String vehicleType,
      @JsonKey(name: 'pickup_date') DateTime pickupDate,
      @JsonKey(name: 'pickup_time') String pickupTime,
      LogisticsStatus status,
      String? notes,
      @JsonKey(name: 'assigned_by') String? assignedBy,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class __$$LogisticsModelImplCopyWithImpl<$Res>
    extends _$LogisticsModelCopyWithImpl<$Res, _$LogisticsModelImpl>
    implements _$$LogisticsModelImplCopyWith<$Res> {
  __$$LogisticsModelImplCopyWithImpl(
      _$LogisticsModelImpl _value, $Res Function(_$LogisticsModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of LogisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? orderId = null,
    Object? driverName = null,
    Object? driverPhone = null,
    Object? vehicleNumber = null,
    Object? vehicleType = null,
    Object? pickupDate = null,
    Object? pickupTime = null,
    Object? status = null,
    Object? notes = freezed,
    Object? assignedBy = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$LogisticsModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      driverName: null == driverName
          ? _value.driverName
          : driverName // ignore: cast_nullable_to_non_nullable
              as String,
      driverPhone: null == driverPhone
          ? _value.driverPhone
          : driverPhone // ignore: cast_nullable_to_non_nullable
              as String,
      vehicleNumber: null == vehicleNumber
          ? _value.vehicleNumber
          : vehicleNumber // ignore: cast_nullable_to_non_nullable
              as String,
      vehicleType: null == vehicleType
          ? _value.vehicleType
          : vehicleType // ignore: cast_nullable_to_non_nullable
              as String,
      pickupDate: null == pickupDate
          ? _value.pickupDate
          : pickupDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      pickupTime: null == pickupTime
          ? _value.pickupTime
          : pickupTime // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as LogisticsStatus,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      assignedBy: freezed == assignedBy
          ? _value.assignedBy
          : assignedBy // ignore: cast_nullable_to_non_nullable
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
class _$LogisticsModelImpl implements _LogisticsModel {
  const _$LogisticsModelImpl(
      {required this.id,
      @JsonKey(name: 'order_id') required this.orderId,
      @JsonKey(name: 'driver_name') required this.driverName,
      @JsonKey(name: 'driver_phone') required this.driverPhone,
      @JsonKey(name: 'vehicle_number') required this.vehicleNumber,
      @JsonKey(name: 'vehicle_type') required this.vehicleType,
      @JsonKey(name: 'pickup_date') required this.pickupDate,
      @JsonKey(name: 'pickup_time') required this.pickupTime,
      required this.status,
      this.notes,
      @JsonKey(name: 'assigned_by') this.assignedBy,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt});

  factory _$LogisticsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LogisticsModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'order_id')
  final String orderId;
  @override
  @JsonKey(name: 'driver_name')
  final String driverName;
  @override
  @JsonKey(name: 'driver_phone')
  final String driverPhone;
  @override
  @JsonKey(name: 'vehicle_number')
  final String vehicleNumber;
  @override
  @JsonKey(name: 'vehicle_type')
  final String vehicleType;
  @override
  @JsonKey(name: 'pickup_date')
  final DateTime pickupDate;
  @override
  @JsonKey(name: 'pickup_time')
  final String pickupTime;
  @override
  final LogisticsStatus status;
  @override
  final String? notes;
  @override
  @JsonKey(name: 'assigned_by')
  final String? assignedBy;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  @override
  String toString() {
    return 'LogisticsModel(id: $id, orderId: $orderId, driverName: $driverName, driverPhone: $driverPhone, vehicleNumber: $vehicleNumber, vehicleType: $vehicleType, pickupDate: $pickupDate, pickupTime: $pickupTime, status: $status, notes: $notes, assignedBy: $assignedBy, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LogisticsModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.driverName, driverName) ||
                other.driverName == driverName) &&
            (identical(other.driverPhone, driverPhone) ||
                other.driverPhone == driverPhone) &&
            (identical(other.vehicleNumber, vehicleNumber) ||
                other.vehicleNumber == vehicleNumber) &&
            (identical(other.vehicleType, vehicleType) ||
                other.vehicleType == vehicleType) &&
            (identical(other.pickupDate, pickupDate) ||
                other.pickupDate == pickupDate) &&
            (identical(other.pickupTime, pickupTime) ||
                other.pickupTime == pickupTime) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.assignedBy, assignedBy) ||
                other.assignedBy == assignedBy) &&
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
      driverName,
      driverPhone,
      vehicleNumber,
      vehicleType,
      pickupDate,
      pickupTime,
      status,
      notes,
      assignedBy,
      createdAt,
      updatedAt);

  /// Create a copy of LogisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LogisticsModelImplCopyWith<_$LogisticsModelImpl> get copyWith =>
      __$$LogisticsModelImplCopyWithImpl<_$LogisticsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LogisticsModelImplToJson(
      this,
    );
  }
}

abstract class _LogisticsModel implements LogisticsModel {
  const factory _LogisticsModel(
          {required final String id,
          @JsonKey(name: 'order_id') required final String orderId,
          @JsonKey(name: 'driver_name') required final String driverName,
          @JsonKey(name: 'driver_phone') required final String driverPhone,
          @JsonKey(name: 'vehicle_number') required final String vehicleNumber,
          @JsonKey(name: 'vehicle_type') required final String vehicleType,
          @JsonKey(name: 'pickup_date') required final DateTime pickupDate,
          @JsonKey(name: 'pickup_time') required final String pickupTime,
          required final LogisticsStatus status,
          final String? notes,
          @JsonKey(name: 'assigned_by') final String? assignedBy,
          @JsonKey(name: 'created_at') required final DateTime createdAt,
          @JsonKey(name: 'updated_at') required final DateTime updatedAt}) =
      _$LogisticsModelImpl;

  factory _LogisticsModel.fromJson(Map<String, dynamic> json) =
      _$LogisticsModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'order_id')
  String get orderId;
  @override
  @JsonKey(name: 'driver_name')
  String get driverName;
  @override
  @JsonKey(name: 'driver_phone')
  String get driverPhone;
  @override
  @JsonKey(name: 'vehicle_number')
  String get vehicleNumber;
  @override
  @JsonKey(name: 'vehicle_type')
  String get vehicleType;
  @override
  @JsonKey(name: 'pickup_date')
  DateTime get pickupDate;
  @override
  @JsonKey(name: 'pickup_time')
  String get pickupTime;
  @override
  LogisticsStatus get status;
  @override
  String? get notes;
  @override
  @JsonKey(name: 'assigned_by')
  String? get assignedBy;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt;

  /// Create a copy of LogisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LogisticsModelImplCopyWith<_$LogisticsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
