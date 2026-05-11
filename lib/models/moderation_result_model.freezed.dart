// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'moderation_result_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ModerationResultModel _$ModerationResultModelFromJson(
    Map<String, dynamic> json) {
  return _ModerationResultModel.fromJson(json);
}

/// @nodoc
mixin _$ModerationResultModel {
  bool get isApproved => throw _privateConstructorUsedError;
  String get actionType => throw _privateConstructorUsedError;
  String? get reason => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this ModerationResultModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ModerationResultModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ModerationResultModelCopyWith<ModerationResultModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ModerationResultModelCopyWith<$Res> {
  factory $ModerationResultModelCopyWith(ModerationResultModel value,
          $Res Function(ModerationResultModel) then) =
      _$ModerationResultModelCopyWithImpl<$Res, ModerationResultModel>;
  @useResult
  $Res call(
      {bool isApproved, String actionType, String? reason, String? notes});
}

/// @nodoc
class _$ModerationResultModelCopyWithImpl<$Res,
        $Val extends ModerationResultModel>
    implements $ModerationResultModelCopyWith<$Res> {
  _$ModerationResultModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ModerationResultModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isApproved = null,
    Object? actionType = null,
    Object? reason = freezed,
    Object? notes = freezed,
  }) {
    return _then(_value.copyWith(
      isApproved: null == isApproved
          ? _value.isApproved
          : isApproved // ignore: cast_nullable_to_non_nullable
              as bool,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ModerationResultModelImplCopyWith<$Res>
    implements $ModerationResultModelCopyWith<$Res> {
  factory _$$ModerationResultModelImplCopyWith(
          _$ModerationResultModelImpl value,
          $Res Function(_$ModerationResultModelImpl) then) =
      __$$ModerationResultModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isApproved, String actionType, String? reason, String? notes});
}

/// @nodoc
class __$$ModerationResultModelImplCopyWithImpl<$Res>
    extends _$ModerationResultModelCopyWithImpl<$Res,
        _$ModerationResultModelImpl>
    implements _$$ModerationResultModelImplCopyWith<$Res> {
  __$$ModerationResultModelImplCopyWithImpl(_$ModerationResultModelImpl _value,
      $Res Function(_$ModerationResultModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ModerationResultModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isApproved = null,
    Object? actionType = null,
    Object? reason = freezed,
    Object? notes = freezed,
  }) {
    return _then(_$ModerationResultModelImpl(
      isApproved: null == isApproved
          ? _value.isApproved
          : isApproved // ignore: cast_nullable_to_non_nullable
              as bool,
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
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ModerationResultModelImpl implements _ModerationResultModel {
  const _$ModerationResultModelImpl(
      {required this.isApproved,
      required this.actionType,
      this.reason,
      this.notes});

  factory _$ModerationResultModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ModerationResultModelImplFromJson(json);

  @override
  final bool isApproved;
  @override
  final String actionType;
  @override
  final String? reason;
  @override
  final String? notes;

  @override
  String toString() {
    return 'ModerationResultModel(isApproved: $isApproved, actionType: $actionType, reason: $reason, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModerationResultModelImpl &&
            (identical(other.isApproved, isApproved) ||
                other.isApproved == isApproved) &&
            (identical(other.actionType, actionType) ||
                other.actionType == actionType) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, isApproved, actionType, reason, notes);

  /// Create a copy of ModerationResultModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModerationResultModelImplCopyWith<_$ModerationResultModelImpl>
      get copyWith => __$$ModerationResultModelImplCopyWithImpl<
          _$ModerationResultModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ModerationResultModelImplToJson(
      this,
    );
  }
}

abstract class _ModerationResultModel implements ModerationResultModel {
  const factory _ModerationResultModel(
      {required final bool isApproved,
      required final String actionType,
      final String? reason,
      final String? notes}) = _$ModerationResultModelImpl;

  factory _ModerationResultModel.fromJson(Map<String, dynamic> json) =
      _$ModerationResultModelImpl.fromJson;

  @override
  bool get isApproved;
  @override
  String get actionType;
  @override
  String? get reason;
  @override
  String? get notes;

  /// Create a copy of ModerationResultModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModerationResultModelImplCopyWith<_$ModerationResultModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
