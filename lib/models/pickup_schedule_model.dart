class PickupScheduleModel {
  final DateTime pickupDate;
  final String pickupTime;
  final String? notes;

  PickupScheduleModel({
    required this.pickupDate,
    required this.pickupTime,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'pickup_date': pickupDate.toIso8601String(),
      'pickup_time': pickupTime,
      'notes': notes,
    };
  }
}
