// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_management_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ListingManagementState _$ListingManagementStateFromJson(
    Map<String, dynamic> json) {
  return _ListingManagementState.fromJson(json);
}

/// @nodoc
mixin _$ListingManagementState {
  ListingFilter get filter => throw _privateConstructorUsedError;
  ListingSort get sort => throw _privateConstructorUsedError;
  String get searchQuery => throw _privateConstructorUsedError;

  /// Serializes this ListingManagementState to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListingManagementState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListingManagementStateCopyWith<ListingManagementState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListingManagementStateCopyWith<$Res> {
  factory $ListingManagementStateCopyWith(ListingManagementState value,
          $Res Function(ListingManagementState) then) =
      _$ListingManagementStateCopyWithImpl<$Res, ListingManagementState>;
  @useResult
  $Res call({ListingFilter filter, ListingSort sort, String searchQuery});
}

/// @nodoc
class _$ListingManagementStateCopyWithImpl<$Res,
        $Val extends ListingManagementState>
    implements $ListingManagementStateCopyWith<$Res> {
  _$ListingManagementStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListingManagementState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? filter = null,
    Object? sort = null,
    Object? searchQuery = null,
  }) {
    return _then(_value.copyWith(
      filter: null == filter
          ? _value.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as ListingFilter,
      sort: null == sort
          ? _value.sort
          : sort // ignore: cast_nullable_to_non_nullable
              as ListingSort,
      searchQuery: null == searchQuery
          ? _value.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ListingManagementStateImplCopyWith<$Res>
    implements $ListingManagementStateCopyWith<$Res> {
  factory _$$ListingManagementStateImplCopyWith(
          _$ListingManagementStateImpl value,
          $Res Function(_$ListingManagementStateImpl) then) =
      __$$ListingManagementStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ListingFilter filter, ListingSort sort, String searchQuery});
}

/// @nodoc
class __$$ListingManagementStateImplCopyWithImpl<$Res>
    extends _$ListingManagementStateCopyWithImpl<$Res,
        _$ListingManagementStateImpl>
    implements _$$ListingManagementStateImplCopyWith<$Res> {
  __$$ListingManagementStateImplCopyWithImpl(
      _$ListingManagementStateImpl _value,
      $Res Function(_$ListingManagementStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListingManagementState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? filter = null,
    Object? sort = null,
    Object? searchQuery = null,
  }) {
    return _then(_$ListingManagementStateImpl(
      filter: null == filter
          ? _value.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as ListingFilter,
      sort: null == sort
          ? _value.sort
          : sort // ignore: cast_nullable_to_non_nullable
              as ListingSort,
      searchQuery: null == searchQuery
          ? _value.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListingManagementStateImpl implements _ListingManagementState {
  const _$ListingManagementStateImpl(
      {this.filter = ListingFilter.all,
      this.sort = ListingSort.newest,
      this.searchQuery = ''});

  factory _$ListingManagementStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListingManagementStateImplFromJson(json);

  @override
  @JsonKey()
  final ListingFilter filter;
  @override
  @JsonKey()
  final ListingSort sort;
  @override
  @JsonKey()
  final String searchQuery;

  @override
  String toString() {
    return 'ListingManagementState(filter: $filter, sort: $sort, searchQuery: $searchQuery)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListingManagementStateImpl &&
            (identical(other.filter, filter) || other.filter == filter) &&
            (identical(other.sort, sort) || other.sort == sort) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, filter, sort, searchQuery);

  /// Create a copy of ListingManagementState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListingManagementStateImplCopyWith<_$ListingManagementStateImpl>
      get copyWith => __$$ListingManagementStateImplCopyWithImpl<
          _$ListingManagementStateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListingManagementStateImplToJson(
      this,
    );
  }
}

abstract class _ListingManagementState implements ListingManagementState {
  const factory _ListingManagementState(
      {final ListingFilter filter,
      final ListingSort sort,
      final String searchQuery}) = _$ListingManagementStateImpl;

  factory _ListingManagementState.fromJson(Map<String, dynamic> json) =
      _$ListingManagementStateImpl.fromJson;

  @override
  ListingFilter get filter;
  @override
  ListingSort get sort;
  @override
  String get searchQuery;

  /// Create a copy of ListingManagementState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListingManagementStateImplCopyWith<_$ListingManagementStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
