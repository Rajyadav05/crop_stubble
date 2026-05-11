// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'relist_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RelistModel _$RelistModelFromJson(Map<String, dynamic> json) {
  return _RelistModel.fromJson(json);
}

/// @nodoc
mixin _$RelistModel {
  @JsonKey(name: 'original_listing_id')
  String get originalListingId => throw _privateConstructorUsedError;
  @JsonKey(name: 'expected_price')
  double get expectedPrice => throw _privateConstructorUsedError;
  @JsonKey(name: 'pickup_date')
  DateTime? get pickupDate => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this RelistModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RelistModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RelistModelCopyWith<RelistModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RelistModelCopyWith<$Res> {
  factory $RelistModelCopyWith(
          RelistModel value, $Res Function(RelistModel) then) =
      _$RelistModelCopyWithImpl<$Res, RelistModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'original_listing_id') String originalListingId,
      @JsonKey(name: 'expected_price') double expectedPrice,
      @JsonKey(name: 'pickup_date') DateTime? pickupDate,
      String? notes});
}

/// @nodoc
class _$RelistModelCopyWithImpl<$Res, $Val extends RelistModel>
    implements $RelistModelCopyWith<$Res> {
  _$RelistModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RelistModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? originalListingId = null,
    Object? expectedPrice = null,
    Object? pickupDate = freezed,
    Object? notes = freezed,
  }) {
    return _then(_value.copyWith(
      originalListingId: null == originalListingId
          ? _value.originalListingId
          : originalListingId // ignore: cast_nullable_to_non_nullable
              as String,
      expectedPrice: null == expectedPrice
          ? _value.expectedPrice
          : expectedPrice // ignore: cast_nullable_to_non_nullable
              as double,
      pickupDate: freezed == pickupDate
          ? _value.pickupDate
          : pickupDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RelistModelImplCopyWith<$Res>
    implements $RelistModelCopyWith<$Res> {
  factory _$$RelistModelImplCopyWith(
          _$RelistModelImpl value, $Res Function(_$RelistModelImpl) then) =
      __$$RelistModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'original_listing_id') String originalListingId,
      @JsonKey(name: 'expected_price') double expectedPrice,
      @JsonKey(name: 'pickup_date') DateTime? pickupDate,
      String? notes});
}

/// @nodoc
class __$$RelistModelImplCopyWithImpl<$Res>
    extends _$RelistModelCopyWithImpl<$Res, _$RelistModelImpl>
    implements _$$RelistModelImplCopyWith<$Res> {
  __$$RelistModelImplCopyWithImpl(
      _$RelistModelImpl _value, $Res Function(_$RelistModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RelistModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? originalListingId = null,
    Object? expectedPrice = null,
    Object? pickupDate = freezed,
    Object? notes = freezed,
  }) {
    return _then(_$RelistModelImpl(
      originalListingId: null == originalListingId
          ? _value.originalListingId
          : originalListingId // ignore: cast_nullable_to_non_nullable
              as String,
      expectedPrice: null == expectedPrice
          ? _value.expectedPrice
          : expectedPrice // ignore: cast_nullable_to_non_nullable
              as double,
      pickupDate: freezed == pickupDate
          ? _value.pickupDate
          : pickupDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RelistModelImpl implements _RelistModel {
  const _$RelistModelImpl(
      {@JsonKey(name: 'original_listing_id') required this.originalListingId,
      @JsonKey(name: 'expected_price') required this.expectedPrice,
      @JsonKey(name: 'pickup_date') this.pickupDate,
      this.notes});

  factory _$RelistModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RelistModelImplFromJson(json);

  @override
  @JsonKey(name: 'original_listing_id')
  final String originalListingId;
  @override
  @JsonKey(name: 'expected_price')
  final double expectedPrice;
  @override
  @JsonKey(name: 'pickup_date')
  final DateTime? pickupDate;
  @override
  final String? notes;

  @override
  String toString() {
    return 'RelistModel(originalListingId: $originalListingId, expectedPrice: $expectedPrice, pickupDate: $pickupDate, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RelistModelImpl &&
            (identical(other.originalListingId, originalListingId) ||
                other.originalListingId == originalListingId) &&
            (identical(other.expectedPrice, expectedPrice) ||
                other.expectedPrice == expectedPrice) &&
            (identical(other.pickupDate, pickupDate) ||
                other.pickupDate == pickupDate) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, originalListingId, expectedPrice, pickupDate, notes);

  /// Create a copy of RelistModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RelistModelImplCopyWith<_$RelistModelImpl> get copyWith =>
      __$$RelistModelImplCopyWithImpl<_$RelistModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RelistModelImplToJson(
      this,
    );
  }
}

abstract class _RelistModel implements RelistModel {
  const factory _RelistModel(
      {@JsonKey(name: 'original_listing_id')
      required final String originalListingId,
      @JsonKey(name: 'expected_price') required final double expectedPrice,
      @JsonKey(name: 'pickup_date') final DateTime? pickupDate,
      final String? notes}) = _$RelistModelImpl;

  factory _RelistModel.fromJson(Map<String, dynamic> json) =
      _$RelistModelImpl.fromJson;

  @override
  @JsonKey(name: 'original_listing_id')
  String get originalListingId;
  @override
  @JsonKey(name: 'expected_price')
  double get expectedPrice;
  @override
  @JsonKey(name: 'pickup_date')
  DateTime? get pickupDate;
  @override
  String? get notes;

  /// Create a copy of RelistModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RelistModelImplCopyWith<_$RelistModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
