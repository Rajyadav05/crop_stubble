// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_image_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ListingImageModel _$ListingImageModelFromJson(Map<String, dynamic> json) {
  return _ListingImageModel.fromJson(json);
}

/// @nodoc
mixin _$ListingImageModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'listing_id')
  String get listingId => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_url')
  String get imageUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this ListingImageModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListingImageModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListingImageModelCopyWith<ListingImageModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListingImageModelCopyWith<$Res> {
  factory $ListingImageModelCopyWith(
          ListingImageModel value, $Res Function(ListingImageModel) then) =
      _$ListingImageModelCopyWithImpl<$Res, ListingImageModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'listing_id') String listingId,
      @JsonKey(name: 'image_url') String imageUrl,
      @JsonKey(name: 'created_at') DateTime createdAt});
}

/// @nodoc
class _$ListingImageModelCopyWithImpl<$Res, $Val extends ListingImageModel>
    implements $ListingImageModelCopyWith<$Res> {
  _$ListingImageModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListingImageModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? listingId = null,
    Object? imageUrl = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      listingId: null == listingId
          ? _value.listingId
          : listingId // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ListingImageModelImplCopyWith<$Res>
    implements $ListingImageModelCopyWith<$Res> {
  factory _$$ListingImageModelImplCopyWith(_$ListingImageModelImpl value,
          $Res Function(_$ListingImageModelImpl) then) =
      __$$ListingImageModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'listing_id') String listingId,
      @JsonKey(name: 'image_url') String imageUrl,
      @JsonKey(name: 'created_at') DateTime createdAt});
}

/// @nodoc
class __$$ListingImageModelImplCopyWithImpl<$Res>
    extends _$ListingImageModelCopyWithImpl<$Res, _$ListingImageModelImpl>
    implements _$$ListingImageModelImplCopyWith<$Res> {
  __$$ListingImageModelImplCopyWithImpl(_$ListingImageModelImpl _value,
      $Res Function(_$ListingImageModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListingImageModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? listingId = null,
    Object? imageUrl = null,
    Object? createdAt = null,
  }) {
    return _then(_$ListingImageModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      listingId: null == listingId
          ? _value.listingId
          : listingId // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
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
class _$ListingImageModelImpl implements _ListingImageModel {
  const _$ListingImageModelImpl(
      {required this.id,
      @JsonKey(name: 'listing_id') required this.listingId,
      @JsonKey(name: 'image_url') required this.imageUrl,
      @JsonKey(name: 'created_at') required this.createdAt});

  factory _$ListingImageModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListingImageModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'listing_id')
  final String listingId;
  @override
  @JsonKey(name: 'image_url')
  final String imageUrl;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @override
  String toString() {
    return 'ListingImageModel(id: $id, listingId: $listingId, imageUrl: $imageUrl, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListingImageModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.listingId, listingId) ||
                other.listingId == listingId) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, listingId, imageUrl, createdAt);

  /// Create a copy of ListingImageModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListingImageModelImplCopyWith<_$ListingImageModelImpl> get copyWith =>
      __$$ListingImageModelImplCopyWithImpl<_$ListingImageModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListingImageModelImplToJson(
      this,
    );
  }
}

abstract class _ListingImageModel implements ListingImageModel {
  const factory _ListingImageModel(
          {required final String id,
          @JsonKey(name: 'listing_id') required final String listingId,
          @JsonKey(name: 'image_url') required final String imageUrl,
          @JsonKey(name: 'created_at') required final DateTime createdAt}) =
      _$ListingImageModelImpl;

  factory _ListingImageModel.fromJson(Map<String, dynamic> json) =
      _$ListingImageModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'listing_id')
  String get listingId;
  @override
  @JsonKey(name: 'image_url')
  String get imageUrl;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;

  /// Create a copy of ListingImageModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListingImageModelImplCopyWith<_$ListingImageModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
