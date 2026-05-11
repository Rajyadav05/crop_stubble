// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ListingModel _$ListingModelFromJson(Map<String, dynamic> json) {
  return _ListingModel.fromJson(json);
}

/// @nodoc
mixin _$ListingModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'farmer_id')
  String get farmerId => throw _privateConstructorUsedError;
  @JsonKey(name: 'field_id')
  String get fieldId => throw _privateConstructorUsedError;
  @JsonKey(name: 'crop_type')
  String get cropType => throw _privateConstructorUsedError;
  @JsonKey(name: 'biomass_type')
  String? get biomassType => throw _privateConstructorUsedError;
  @JsonKey(name: 'residue_quantity')
  double get residueQuantity => throw _privateConstructorUsedError;
  @JsonKey(name: 'moisture_level')
  double? get moistureLevel => throw _privateConstructorUsedError;
  @JsonKey(name: 'expected_price')
  double get expectedPrice => throw _privateConstructorUsedError;
  @JsonKey(name: 'estimated_market_price')
  double get estimatedMarketPrice => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  ListingStatus get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'pickup_date')
  DateTime? get pickupDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'harvest_date')
  DateTime? get harvestDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'storage_availability')
  bool get storageAvailability => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  @JsonKey(name: 'deleted_at')
  DateTime? get deletedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'paused_at')
  DateTime? get pausedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'relisted_from_id')
  String? get relistedFromId => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ListingModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListingModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListingModelCopyWith<ListingModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListingModelCopyWith<$Res> {
  factory $ListingModelCopyWith(
          ListingModel value, $Res Function(ListingModel) then) =
      _$ListingModelCopyWithImpl<$Res, ListingModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'farmer_id') String farmerId,
      @JsonKey(name: 'field_id') String fieldId,
      @JsonKey(name: 'crop_type') String cropType,
      @JsonKey(name: 'biomass_type') String? biomassType,
      @JsonKey(name: 'residue_quantity') double residueQuantity,
      @JsonKey(name: 'moisture_level') double? moistureLevel,
      @JsonKey(name: 'expected_price') double expectedPrice,
      @JsonKey(name: 'estimated_market_price') double estimatedMarketPrice,
      @JsonKey(name: 'status') ListingStatus status,
      @JsonKey(name: 'pickup_date') DateTime? pickupDate,
      @JsonKey(name: 'harvest_date') DateTime? harvestDate,
      @JsonKey(name: 'storage_availability') bool storageAvailability,
      String? notes,
      @JsonKey(name: 'deleted_at') DateTime? deletedAt,
      @JsonKey(name: 'paused_at') DateTime? pausedAt,
      @JsonKey(name: 'relisted_from_id') String? relistedFromId,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class _$ListingModelCopyWithImpl<$Res, $Val extends ListingModel>
    implements $ListingModelCopyWith<$Res> {
  _$ListingModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListingModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? farmerId = null,
    Object? fieldId = null,
    Object? cropType = null,
    Object? biomassType = freezed,
    Object? residueQuantity = null,
    Object? moistureLevel = freezed,
    Object? expectedPrice = null,
    Object? estimatedMarketPrice = null,
    Object? status = null,
    Object? pickupDate = freezed,
    Object? harvestDate = freezed,
    Object? storageAvailability = null,
    Object? notes = freezed,
    Object? deletedAt = freezed,
    Object? pausedAt = freezed,
    Object? relistedFromId = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      farmerId: null == farmerId
          ? _value.farmerId
          : farmerId // ignore: cast_nullable_to_non_nullable
              as String,
      fieldId: null == fieldId
          ? _value.fieldId
          : fieldId // ignore: cast_nullable_to_non_nullable
              as String,
      cropType: null == cropType
          ? _value.cropType
          : cropType // ignore: cast_nullable_to_non_nullable
              as String,
      biomassType: freezed == biomassType
          ? _value.biomassType
          : biomassType // ignore: cast_nullable_to_non_nullable
              as String?,
      residueQuantity: null == residueQuantity
          ? _value.residueQuantity
          : residueQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      moistureLevel: freezed == moistureLevel
          ? _value.moistureLevel
          : moistureLevel // ignore: cast_nullable_to_non_nullable
              as double?,
      expectedPrice: null == expectedPrice
          ? _value.expectedPrice
          : expectedPrice // ignore: cast_nullable_to_non_nullable
              as double,
      estimatedMarketPrice: null == estimatedMarketPrice
          ? _value.estimatedMarketPrice
          : estimatedMarketPrice // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as ListingStatus,
      pickupDate: freezed == pickupDate
          ? _value.pickupDate
          : pickupDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      harvestDate: freezed == harvestDate
          ? _value.harvestDate
          : harvestDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      storageAvailability: null == storageAvailability
          ? _value.storageAvailability
          : storageAvailability // ignore: cast_nullable_to_non_nullable
              as bool,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      pausedAt: freezed == pausedAt
          ? _value.pausedAt
          : pausedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      relistedFromId: freezed == relistedFromId
          ? _value.relistedFromId
          : relistedFromId // ignore: cast_nullable_to_non_nullable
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
abstract class _$$ListingModelImplCopyWith<$Res>
    implements $ListingModelCopyWith<$Res> {
  factory _$$ListingModelImplCopyWith(
          _$ListingModelImpl value, $Res Function(_$ListingModelImpl) then) =
      __$$ListingModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'farmer_id') String farmerId,
      @JsonKey(name: 'field_id') String fieldId,
      @JsonKey(name: 'crop_type') String cropType,
      @JsonKey(name: 'biomass_type') String? biomassType,
      @JsonKey(name: 'residue_quantity') double residueQuantity,
      @JsonKey(name: 'moisture_level') double? moistureLevel,
      @JsonKey(name: 'expected_price') double expectedPrice,
      @JsonKey(name: 'estimated_market_price') double estimatedMarketPrice,
      @JsonKey(name: 'status') ListingStatus status,
      @JsonKey(name: 'pickup_date') DateTime? pickupDate,
      @JsonKey(name: 'harvest_date') DateTime? harvestDate,
      @JsonKey(name: 'storage_availability') bool storageAvailability,
      String? notes,
      @JsonKey(name: 'deleted_at') DateTime? deletedAt,
      @JsonKey(name: 'paused_at') DateTime? pausedAt,
      @JsonKey(name: 'relisted_from_id') String? relistedFromId,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class __$$ListingModelImplCopyWithImpl<$Res>
    extends _$ListingModelCopyWithImpl<$Res, _$ListingModelImpl>
    implements _$$ListingModelImplCopyWith<$Res> {
  __$$ListingModelImplCopyWithImpl(
      _$ListingModelImpl _value, $Res Function(_$ListingModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListingModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? farmerId = null,
    Object? fieldId = null,
    Object? cropType = null,
    Object? biomassType = freezed,
    Object? residueQuantity = null,
    Object? moistureLevel = freezed,
    Object? expectedPrice = null,
    Object? estimatedMarketPrice = null,
    Object? status = null,
    Object? pickupDate = freezed,
    Object? harvestDate = freezed,
    Object? storageAvailability = null,
    Object? notes = freezed,
    Object? deletedAt = freezed,
    Object? pausedAt = freezed,
    Object? relistedFromId = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$ListingModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      farmerId: null == farmerId
          ? _value.farmerId
          : farmerId // ignore: cast_nullable_to_non_nullable
              as String,
      fieldId: null == fieldId
          ? _value.fieldId
          : fieldId // ignore: cast_nullable_to_non_nullable
              as String,
      cropType: null == cropType
          ? _value.cropType
          : cropType // ignore: cast_nullable_to_non_nullable
              as String,
      biomassType: freezed == biomassType
          ? _value.biomassType
          : biomassType // ignore: cast_nullable_to_non_nullable
              as String?,
      residueQuantity: null == residueQuantity
          ? _value.residueQuantity
          : residueQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      moistureLevel: freezed == moistureLevel
          ? _value.moistureLevel
          : moistureLevel // ignore: cast_nullable_to_non_nullable
              as double?,
      expectedPrice: null == expectedPrice
          ? _value.expectedPrice
          : expectedPrice // ignore: cast_nullable_to_non_nullable
              as double,
      estimatedMarketPrice: null == estimatedMarketPrice
          ? _value.estimatedMarketPrice
          : estimatedMarketPrice // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as ListingStatus,
      pickupDate: freezed == pickupDate
          ? _value.pickupDate
          : pickupDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      harvestDate: freezed == harvestDate
          ? _value.harvestDate
          : harvestDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      storageAvailability: null == storageAvailability
          ? _value.storageAvailability
          : storageAvailability // ignore: cast_nullable_to_non_nullable
              as bool,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      pausedAt: freezed == pausedAt
          ? _value.pausedAt
          : pausedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      relistedFromId: freezed == relistedFromId
          ? _value.relistedFromId
          : relistedFromId // ignore: cast_nullable_to_non_nullable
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
class _$ListingModelImpl implements _ListingModel {
  const _$ListingModelImpl(
      {required this.id,
      @JsonKey(name: 'farmer_id') required this.farmerId,
      @JsonKey(name: 'field_id') required this.fieldId,
      @JsonKey(name: 'crop_type') required this.cropType,
      @JsonKey(name: 'biomass_type') this.biomassType,
      @JsonKey(name: 'residue_quantity') required this.residueQuantity,
      @JsonKey(name: 'moisture_level') this.moistureLevel,
      @JsonKey(name: 'expected_price') required this.expectedPrice,
      @JsonKey(name: 'estimated_market_price')
      required this.estimatedMarketPrice,
      @JsonKey(name: 'status') this.status = ListingStatus.pending,
      @JsonKey(name: 'pickup_date') this.pickupDate,
      @JsonKey(name: 'harvest_date') this.harvestDate,
      @JsonKey(name: 'storage_availability') this.storageAvailability = false,
      this.notes,
      @JsonKey(name: 'deleted_at') this.deletedAt,
      @JsonKey(name: 'paused_at') this.pausedAt,
      @JsonKey(name: 'relisted_from_id') this.relistedFromId,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt});

  factory _$ListingModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListingModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'farmer_id')
  final String farmerId;
  @override
  @JsonKey(name: 'field_id')
  final String fieldId;
  @override
  @JsonKey(name: 'crop_type')
  final String cropType;
  @override
  @JsonKey(name: 'biomass_type')
  final String? biomassType;
  @override
  @JsonKey(name: 'residue_quantity')
  final double residueQuantity;
  @override
  @JsonKey(name: 'moisture_level')
  final double? moistureLevel;
  @override
  @JsonKey(name: 'expected_price')
  final double expectedPrice;
  @override
  @JsonKey(name: 'estimated_market_price')
  final double estimatedMarketPrice;
  @override
  @JsonKey(name: 'status')
  final ListingStatus status;
  @override
  @JsonKey(name: 'pickup_date')
  final DateTime? pickupDate;
  @override
  @JsonKey(name: 'harvest_date')
  final DateTime? harvestDate;
  @override
  @JsonKey(name: 'storage_availability')
  final bool storageAvailability;
  @override
  final String? notes;
  @override
  @JsonKey(name: 'deleted_at')
  final DateTime? deletedAt;
  @override
  @JsonKey(name: 'paused_at')
  final DateTime? pausedAt;
  @override
  @JsonKey(name: 'relisted_from_id')
  final String? relistedFromId;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  @override
  String toString() {
    return 'ListingModel(id: $id, farmerId: $farmerId, fieldId: $fieldId, cropType: $cropType, biomassType: $biomassType, residueQuantity: $residueQuantity, moistureLevel: $moistureLevel, expectedPrice: $expectedPrice, estimatedMarketPrice: $estimatedMarketPrice, status: $status, pickupDate: $pickupDate, harvestDate: $harvestDate, storageAvailability: $storageAvailability, notes: $notes, deletedAt: $deletedAt, pausedAt: $pausedAt, relistedFromId: $relistedFromId, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListingModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.farmerId, farmerId) ||
                other.farmerId == farmerId) &&
            (identical(other.fieldId, fieldId) || other.fieldId == fieldId) &&
            (identical(other.cropType, cropType) ||
                other.cropType == cropType) &&
            (identical(other.biomassType, biomassType) ||
                other.biomassType == biomassType) &&
            (identical(other.residueQuantity, residueQuantity) ||
                other.residueQuantity == residueQuantity) &&
            (identical(other.moistureLevel, moistureLevel) ||
                other.moistureLevel == moistureLevel) &&
            (identical(other.expectedPrice, expectedPrice) ||
                other.expectedPrice == expectedPrice) &&
            (identical(other.estimatedMarketPrice, estimatedMarketPrice) ||
                other.estimatedMarketPrice == estimatedMarketPrice) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.pickupDate, pickupDate) ||
                other.pickupDate == pickupDate) &&
            (identical(other.harvestDate, harvestDate) ||
                other.harvestDate == harvestDate) &&
            (identical(other.storageAvailability, storageAvailability) ||
                other.storageAvailability == storageAvailability) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt) &&
            (identical(other.pausedAt, pausedAt) ||
                other.pausedAt == pausedAt) &&
            (identical(other.relistedFromId, relistedFromId) ||
                other.relistedFromId == relistedFromId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        farmerId,
        fieldId,
        cropType,
        biomassType,
        residueQuantity,
        moistureLevel,
        expectedPrice,
        estimatedMarketPrice,
        status,
        pickupDate,
        harvestDate,
        storageAvailability,
        notes,
        deletedAt,
        pausedAt,
        relistedFromId,
        createdAt,
        updatedAt
      ]);

  /// Create a copy of ListingModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListingModelImplCopyWith<_$ListingModelImpl> get copyWith =>
      __$$ListingModelImplCopyWithImpl<_$ListingModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListingModelImplToJson(
      this,
    );
  }
}

abstract class _ListingModel implements ListingModel {
  const factory _ListingModel(
      {required final String id,
      @JsonKey(name: 'farmer_id') required final String farmerId,
      @JsonKey(name: 'field_id') required final String fieldId,
      @JsonKey(name: 'crop_type') required final String cropType,
      @JsonKey(name: 'biomass_type') final String? biomassType,
      @JsonKey(name: 'residue_quantity') required final double residueQuantity,
      @JsonKey(name: 'moisture_level') final double? moistureLevel,
      @JsonKey(name: 'expected_price') required final double expectedPrice,
      @JsonKey(name: 'estimated_market_price')
      required final double estimatedMarketPrice,
      @JsonKey(name: 'status') final ListingStatus status,
      @JsonKey(name: 'pickup_date') final DateTime? pickupDate,
      @JsonKey(name: 'harvest_date') final DateTime? harvestDate,
      @JsonKey(name: 'storage_availability') final bool storageAvailability,
      final String? notes,
      @JsonKey(name: 'deleted_at') final DateTime? deletedAt,
      @JsonKey(name: 'paused_at') final DateTime? pausedAt,
      @JsonKey(name: 'relisted_from_id') final String? relistedFromId,
      @JsonKey(name: 'created_at') required final DateTime createdAt,
      @JsonKey(name: 'updated_at')
      required final DateTime updatedAt}) = _$ListingModelImpl;

  factory _ListingModel.fromJson(Map<String, dynamic> json) =
      _$ListingModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'farmer_id')
  String get farmerId;
  @override
  @JsonKey(name: 'field_id')
  String get fieldId;
  @override
  @JsonKey(name: 'crop_type')
  String get cropType;
  @override
  @JsonKey(name: 'biomass_type')
  String? get biomassType;
  @override
  @JsonKey(name: 'residue_quantity')
  double get residueQuantity;
  @override
  @JsonKey(name: 'moisture_level')
  double? get moistureLevel;
  @override
  @JsonKey(name: 'expected_price')
  double get expectedPrice;
  @override
  @JsonKey(name: 'estimated_market_price')
  double get estimatedMarketPrice;
  @override
  @JsonKey(name: 'status')
  ListingStatus get status;
  @override
  @JsonKey(name: 'pickup_date')
  DateTime? get pickupDate;
  @override
  @JsonKey(name: 'harvest_date')
  DateTime? get harvestDate;
  @override
  @JsonKey(name: 'storage_availability')
  bool get storageAvailability;
  @override
  String? get notes;
  @override
  @JsonKey(name: 'deleted_at')
  DateTime? get deletedAt;
  @override
  @JsonKey(name: 'paused_at')
  DateTime? get pausedAt;
  @override
  @JsonKey(name: 'relisted_from_id')
  String? get relistedFromId;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt;

  /// Create a copy of ListingModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListingModelImplCopyWith<_$ListingModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
