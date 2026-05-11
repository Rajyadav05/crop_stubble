// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_action_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AdminActionModel _$AdminActionModelFromJson(Map<String, dynamic> json) {
  return _AdminActionModel.fromJson(json);
}

/// @nodoc
mixin _$AdminActionModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'admin_id')
  String get adminId => throw _privateConstructorUsedError;
  @JsonKey(name: 'listing_id')
  String get listingId => throw _privateConstructorUsedError;
  @JsonKey(name: 'action_type')
  String get actionType => throw _privateConstructorUsedError;
  String? get reason => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this AdminActionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminActionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminActionModelCopyWith<AdminActionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminActionModelCopyWith<$Res> {
  factory $AdminActionModelCopyWith(
          AdminActionModel value, $Res Function(AdminActionModel) then) =
      _$AdminActionModelCopyWithImpl<$Res, AdminActionModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'admin_id') String adminId,
      @JsonKey(name: 'listing_id') String listingId,
      @JsonKey(name: 'action_type') String actionType,
      String? reason,
      String? notes,
      @JsonKey(name: 'created_at') DateTime createdAt});
}

/// @nodoc
class _$AdminActionModelCopyWithImpl<$Res, $Val extends AdminActionModel>
    implements $AdminActionModelCopyWith<$Res> {
  _$AdminActionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminActionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? adminId = null,
    Object? listingId = null,
    Object? actionType = null,
    Object? reason = freezed,
    Object? notes = freezed,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      adminId: null == adminId
          ? _value.adminId
          : adminId // ignore: cast_nullable_to_non_nullable
              as String,
      listingId: null == listingId
          ? _value.listingId
          : listingId // ignore: cast_nullable_to_non_nullable
              as String,
      actionType: null == actionType
          ? _value.actionType
          : actionType // ignore: cast_nullable_to_non_nullable
              as String,
      reason: freezed == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AdminActionModelImplCopyWith<$Res>
    implements $AdminActionModelCopyWith<$Res> {
  factory _$$AdminActionModelImplCopyWith(_$AdminActionModelImpl value,
          $Res Function(_$AdminActionModelImpl) then) =
      __$$AdminActionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'admin_id') String adminId,
      @JsonKey(name: 'listing_id') String listingId,
      @JsonKey(name: 'action_type') String actionType,
      String? reason,
      String? notes,
      @JsonKey(name: 'created_at') DateTime createdAt});
}

/// @nodoc
class __$$AdminActionModelImplCopyWithImpl<$Res>
    extends _$AdminActionModelCopyWithImpl<$Res, _$AdminActionModelImpl>
    implements _$$AdminActionModelImplCopyWith<$Res> {
  __$$AdminActionModelImplCopyWithImpl(_$AdminActionModelImpl _value,
      $Res Function(_$AdminActionModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of AdminActionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? adminId = null,
    Object? listingId = null,
    Object? actionType = null,
    Object? reason = freezed,
    Object? notes = freezed,
    Object? createdAt = null,
  }) {
    return _then(_$AdminActionModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      adminId: null == adminId
          ? _value.adminId
          : adminId // ignore: cast_nullable_to_non_nullable
              as String,
      listingId: null == listingId
          ? _value.listingId
          : listingId // ignore: cast_nullable_to_non_nullable
              as String,
      actionType: null == actionType
          ? _value.actionType
          : actionType // ignore: cast_nullable_to_non_nullable
              as String,
      reason: freezed == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminActionModelImpl implements _AdminActionModel {
  const _$AdminActionModelImpl(
      {required this.id,
      @JsonKey(name: 'admin_id') required this.adminId,
      @JsonKey(name: 'listing_id') required this.listingId,
      @JsonKey(name: 'action_type') required this.actionType,
      this.reason,
      this.notes,
      @JsonKey(name: 'created_at') required this.createdAt});

  factory _$AdminActionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminActionModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'admin_id')
  final String adminId;
  @override
  @JsonKey(name: 'listing_id')
  final String listingId;
  @override
  @JsonKey(name: 'action_type')
  final String actionType;
  @override
  final String? reason;
  @override
  final String? notes;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @override
  String toString() {
    return 'AdminActionModel(id: $id, adminId: $adminId, listingId: $listingId, actionType: $actionType, reason: $reason, notes: $notes, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminActionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.adminId, adminId) || other.adminId == adminId) &&
            (identical(other.listingId, listingId) ||
                other.listingId == listingId) &&
            (identical(other.actionType, actionType) ||
                other.actionType == actionType) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, adminId, listingId,
      actionType, reason, notes, createdAt);

  /// Create a copy of AdminActionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminActionModelImplCopyWith<_$AdminActionModelImpl> get copyWith =>
      __$$AdminActionModelImplCopyWithImpl<_$AdminActionModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminActionModelImplToJson(
      this,
    );
  }
}

abstract class _AdminActionModel implements AdminActionModel {
  const factory _AdminActionModel(
          {required final String id,
          @JsonKey(name: 'admin_id') required final String adminId,
          @JsonKey(name: 'listing_id') required final String listingId,
          @JsonKey(name: 'action_type') required final String actionType,
          final String? reason,
          final String? notes,
          @JsonKey(name: 'created_at') required final DateTime createdAt}) =
      _$AdminActionModelImpl;

  factory _AdminActionModel.fromJson(Map<String, dynamic> json) =
      _$AdminActionModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'admin_id')
  String get adminId;
  @override
  @JsonKey(name: 'listing_id')
  String get listingId;
  @override
  @JsonKey(name: 'action_type')
  String get actionType;
  @override
  String? get reason;
  @override
  String? get notes;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;

  /// Create a copy of AdminActionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminActionModelImplCopyWith<_$AdminActionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
