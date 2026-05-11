import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/logistics_model.dart';

class LogisticsRepository {
  final SupabaseClient _supabase;

  LogisticsRepository(this._supabase);

  Future<LogisticsModel> createLogisticsAssignment(LogisticsModel logistics) async {
    final response = await _supabase.from('logistics').insert({
      'order_id': logistics.orderId,
      'driver_name': logistics.driverName,
      'driver_phone': logistics.driverPhone,
      'vehicle_number': logistics.vehicleNumber,
      'vehicle_type': logistics.vehicleType,
      'pickup_date': logistics.pickupDate.toIso8601String().split('T')[0], // format as YYYY-MM-DD
      'pickup_time': logistics.pickupTime,
      'status': logistics.status.name,
      'notes': logistics.notes,
      'assigned_by': logistics.assignedBy,
    }).select().single();

    return LogisticsModel.fromJson(response);
  }

  Future<List<LogisticsModel>> fetchLogisticsTasks() async {
    // RLS handles filtering to only tasks associated with the current user's orders
    final response = await _supabase
        .from('logistics')
        .select()
        .order('created_at', ascending: false);

    return (response as List).map((json) => LogisticsModel.fromJson(json)).toList();
  }

  Future<LogisticsModel?> fetchLogisticsDetails(String orderId) async {
    final response = await _supabase
        .from('logistics')
        .select()
        .eq('order_id', orderId)
        .maybeSingle();

    if (response == null) return null;
    return LogisticsModel.fromJson(response);
  }

  Future<void> updateLogisticsStatus(String logisticsId, LogisticsStatus status) async {
    await _supabase
        .from('logistics')
        .update({'status': status.name})
        .eq('id', logisticsId);
  }

  Future<void> reschedulePickup(String logisticsId, DateTime newDate, String newTime) async {
    await _supabase
        .from('logistics')
        .update({
          'pickup_date': newDate.toIso8601String().split('T')[0],
          'pickup_time': newTime,
        })
        .eq('id', logisticsId);
  }

  Future<void> completeDelivery(String logisticsId) async {
    // Setting status to 'completed' triggers the backend function to complete the parent order
    await updateLogisticsStatus(logisticsId, LogisticsStatus.completed);
  }

  Future<void> cancelLogistics(String logisticsId) async {
    // Setting status to 'cancelled' triggers the backend function to revert the parent order
    await updateLogisticsStatus(logisticsId, LogisticsStatus.cancelled);
  }
}
