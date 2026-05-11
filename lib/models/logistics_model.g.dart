// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LogisticsModelImpl _$$LogisticsModelImplFromJson(Map<String, dynamic> json) =>
    _$LogisticsModelImpl(
      id: json['id'] as String,
      orderId: json['order_id'] as String,
      driverName: json['driver_name'] as String,
      driverPhone: json['driver_phone'] as String,
      vehicleNumber: json['vehicle_number'] as String,
      vehicleType: json['vehicle_type'] as String,
      pickupDate: DateTime.parse(json['pickup_date'] as String),
      pickupTime: json['pickup_time'] as String,
      status: $enumDecode(_$LogisticsStatusEnumMap, json['status']),
      notes: json['notes'] as String?,
      assignedBy: json['assigned_by'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$LogisticsModelImplToJson(
        _$LogisticsModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'order_id': instance.orderId,
      'driver_name': instance.driverName,
      'driver_phone': instance.driverPhone,
      'vehicle_number': instance.vehicleNumber,
      'vehicle_type': instance.vehicleType,
      'pickup_date': instance.pickupDate.toIso8601String(),
      'pickup_time': instance.pickupTime,
      'status': _$LogisticsStatusEnumMap[instance.status]!,
      'notes': instance.notes,
      'assigned_by': instance.assignedBy,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

const _$LogisticsStatusEnumMap = {
  LogisticsStatus.assigned: 'assigned',
  LogisticsStatus.pickup_pending: 'pickup_pending',
  LogisticsStatus.in_transit: 'in_transit',
  LogisticsStatus.delivered: 'delivered',
  LogisticsStatus.completed: 'completed',
  LogisticsStatus.cancelled: 'cancelled',
};
