// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_analytics_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ListingAnalyticsModel _$ListingAnalyticsModelFromJson(
    Map<String, dynamic> json) {
  return _ListingAnalyticsModel.fromJson(json);
}

/// @nodoc
mixin _$ListingAnalyticsModel {
  @JsonKey(name: 'total_listings')
  int get totalListings => throw _privateConstructorUsedError;
  @JsonKey(name: 'active_count')
  int get activeCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'pending_count')
  int get pendingCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'sold_count')
  int get soldCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'paused_count')
  int get pausedCount => throw _privateConstructorUsedError;

  /// Serializes this ListingAnalyticsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListingAnalyticsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListingAnalyticsModelCopyWith<ListingAnalyticsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListingAnalyticsModelCopyWith<$Res> {
  factory $ListingAnalyticsModelCopyWith(ListingAnalyticsModel value,
          $Res Function(ListingAnalyticsModel) then) =
      _$ListingAnalyticsModelCopyWithImpl<$Res, ListingAnalyticsModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'total_listings') int totalListings,
      @JsonKey(name: 'active_count') int activeCount,
      @JsonKey(name: 'pending_count') int pendingCount,
      @JsonKey(name: 'sold_count') int soldCount,
      @JsonKey(name: 'paused_count') int pausedCount});
}

/// @nodoc
class _$ListingAnalyticsModelCopyWithImpl<$Res,
        $Val extends ListingAnalyticsModel>
    implements $ListingAnalyticsModelCopyWith<$Res> {
  _$ListingAnalyticsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListingAnalyticsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalListings = null,
    Object? activeCount = null,
    Object? pendingCount = null,
    Object? soldCount = null,
    Object? pausedCount = null,
  }) {
    return _then(_value.copyWith(
      totalListings: null == totalListings
          ? _value.totalListings
          : totalListings // ignore: cast_nullable_to_non_nullable
              as int,
      activeCount: null == activeCount
          ? _value.activeCount
          : activeCount // ignore: cast_nullable_to_non_nullable
              as int,
      pendingCount: null == pendingCount
          ? _value.pendingCount
          : pendingCount // ignore: cast_nullable_to_non_nullable
              as int,
      soldCount: null == soldCount
          ? _value.soldCount
          : soldCount // ignore: cast_nullable_to_non_nullable
              as int,
      pausedCount: null == pausedCount
          ? _value.pausedCount
          : pausedCount // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ListingAnalyticsModelImplCopyWith<$Res>
    implements $ListingAnalyticsModelCopyWith<$Res> {
  factory _$$ListingAnalyticsModelImplCopyWith(
          _$ListingAnalyticsModelImpl value,
          $Res Function(_$ListingAnalyticsModelImpl) then) =
      __$$ListingAnalyticsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'total_listings') int totalListings,
      @JsonKey(name: 'active_count') int activeCount,
      @JsonKey(name: 'pending_count') int pendingCount,
      @JsonKey(name: 'sold_count') int soldCount,
      @JsonKey(name: 'paused_count') int pausedCount});
}

/// @nodoc
class __$$ListingAnalyticsModelImplCopyWithImpl<$Res>
    extends _$ListingAnalyticsModelCopyWithImpl<$Res,
        _$ListingAnalyticsModelImpl>
    implements _$$ListingAnalyticsModelImplCopyWith<$Res> {
  __$$ListingAnalyticsModelImplCopyWithImpl(_$ListingAnalyticsModelImpl _value,
      $Res Function(_$ListingAnalyticsModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListingAnalyticsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalListings = null,
    Object? activeCount = null,
    Object? pendingCount = null,
    Object? soldCount = null,
    Object? pausedCount = null,
  }) {
    return _then(_$ListingAnalyticsModelImpl(
      totalListings: null == totalListings
          ? _value.totalListings
          : totalListings // ignore: cast_nullable_to_non_nullable
              as int,
      activeCount: null == activeCount
          ? _value.activeCount
          : activeCount // ignore: cast_nullable_to_non_nullable
              as int,
      pendingCount: null == pendingCount
          ? _value.pendingCount
          : pendingCount // ignore: cast_nullable_to_non_nullable
              as int,
      soldCount: null == soldCount
          ? _value.soldCount
          : soldCount // ignore: cast_nullable_to_non_nullable
              as int,
      pausedCount: null == pausedCount
          ? _value.pausedCount
          : pausedCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListingAnalyticsModelImpl implements _ListingAnalyticsModel {
  const _$ListingAnalyticsModelImpl(
      {@JsonKey(name: 'total_listings') this.totalListings = 0,
      @JsonKey(name: 'active_count') this.activeCount = 0,
      @JsonKey(name: 'pending_count') this.pendingCount = 0,
      @JsonKey(name: 'sold_count') this.soldCount = 0,
      @JsonKey(name: 'paused_count') this.pausedCount = 0});

  factory _$ListingAnalyticsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListingAnalyticsModelImplFromJson(json);

  @override
  @JsonKey(name: 'total_listings')
  final int totalListings;
  @override
  @JsonKey(name: 'active_count')
  final int activeCount;
  @override
  @JsonKey(name: 'pending_count')
  final int pendingCount;
  @override
  @JsonKey(name: 'sold_count')
  final int soldCount;
  @override
  @JsonKey(name: 'paused_count')
  final int pausedCount;

  @override
  String toString() {
    return 'ListingAnalyticsModel(totalListings: $totalListings, activeCount: $activeCount, pendingCount: $pendingCount, soldCount: $soldCount, pausedCount: $pausedCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListingAnalyticsModelImpl &&
            (identical(other.totalListings, totalListings) ||
                other.totalListings == totalListings) &&
            (identical(other.activeCount, activeCount) ||
                other.activeCount == activeCount) &&
            (identical(other.pendingCount, pendingCount) ||
                other.pendingCount == pendingCount) &&
            (identical(other.soldCount, soldCount) ||
                other.soldCount == soldCount) &&
            (identical(other.pausedCount, pausedCount) ||
                other.pausedCount == pausedCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalListings, activeCount,
      pendingCount, soldCount, pausedCount);

  /// Create a copy of ListingAnalyticsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListingAnalyticsModelImplCopyWith<_$ListingAnalyticsModelImpl>
      get copyWith => __$$ListingAnalyticsModelImplCopyWithImpl<
          _$ListingAnalyticsModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListingAnalyticsModelImplToJson(
      this,
    );
  }
}

abstract class _ListingAnalyticsModel implements ListingAnalyticsModel {
  const factory _ListingAnalyticsModel(
          {@JsonKey(name: 'total_listings') final int totalListings,
          @JsonKey(name: 'active_count') final int activeCount,
          @JsonKey(name: 'pending_count') final int pendingCount,
          @JsonKey(name: 'sold_count') final int soldCount,
          @JsonKey(name: 'paused_count') final int pausedCount}) =
      _$ListingAnalyticsModelImpl;

  factory _ListingAnalyticsModel.fromJson(Map<String, dynamic> json) =
      _$ListingAnalyticsModelImpl.fromJson;

  @override
  @JsonKey(name: 'total_listings')
  int get totalListings;
  @override
  @JsonKey(name: 'active_count')
  int get activeCount;
  @override
  @JsonKey(name: 'pending_count')
  int get pendingCount;
  @override
  @JsonKey(name: 'sold_count')
  int get soldCount;
  @override
  @JsonKey(name: 'paused_count')
  int get pausedCount;

  /// Create a copy of ListingAnalyticsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListingAnalyticsModelImplCopyWith<_$ListingAnalyticsModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
