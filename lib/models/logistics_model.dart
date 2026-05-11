import 'package:freezed_annotation/freezed_annotation.dart';

part 'logistics_model.freezed.dart';
part 'logistics_model.g.dart';

enum LogisticsStatus {
  assigned,
  pickup_pending,
  in_transit,
  delivered,
  completed,
  cancelled
}

extension LogisticsStatusExtension on LogisticsStatus {
  String get displayName {
    switch (this) {
      case LogisticsStatus.assigned:
        return 'Assigned';
      case LogisticsStatus.pickup_pending:
        return 'Pickup Pending';
      case LogisticsStatus.in_transit:
        return 'In Transit';
      case LogisticsStatus.delivered:
        return 'Delivered';
      case LogisticsStatus.completed:
        return 'Completed';
      case LogisticsStatus.cancelled:
        return 'Cancelled';
    }
  }
}

@freezed
class LogisticsModel with _$LogisticsModel {
  const factory LogisticsModel({
    required String id,
    @JsonKey(name: 'order_id') required String orderId,
    @JsonKey(name: 'driver_name') required String driverName,
    @JsonKey(name: 'driver_phone') required String driverPhone,
    @JsonKey(name: 'vehicle_number') required String vehicleNumber,
    @JsonKey(name: 'vehicle_type') required String vehicleType,
    @JsonKey(name: 'pickup_date') required DateTime pickupDate,
    @JsonKey(name: 'pickup_time') required String pickupTime,
    required LogisticsStatus status,
    String? notes,
    @JsonKey(name: 'assigned_by') String? assignedBy,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _LogisticsModel;

  factory LogisticsModel.fromJson(Map<String, dynamic> json) => _$LogisticsModelFromJson(json);
}
