import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/order_model.dart';

class OrderRepository {
  final SupabaseClient _supabase;

  OrderRepository(this._supabase);

  Future<List<OrderModel>> fetchFarmerOrders(String farmerId) async {
    final response = await _supabase
        .from('orders')
        .select()
        .eq('farmer_id', farmerId)
        .order('created_at', ascending: false);
    
    return (response as List).map((json) => OrderModel.fromJson(json)).toList();
  }

  Future<void> updateOrderStatus(String orderId, OrderStatus status) async {
    await _supabase
        .from('orders')
        .update({'status': status.name})
        .eq('id', orderId);
  }

  Future<void> acceptOrder(String orderId) async {
    // Calls the secure RPC to lock the listing and reject other orders
    await _supabase.rpc('accept_order', params: {
      'order_id_param': orderId,
    });
  }

  // MVP ONLY: Simulation layer to generate mock buyer requests
  Future<void> simulateBuyerRequest({
    required String listingId,
    required String farmerId,
    required double offeredPrice,
    required double quantity,
  }) async {
    final payload = {
      'listing_id': listingId,
      'farmer_id': farmerId,
      'buyer_id': farmerId,
      'offered_price': offeredPrice,
      'quantity': quantity,
      'status': OrderStatus.requested.name,
    };

    // UUID Defense: Clean up empty strings
    payload.removeWhere((key, value) => (key.endsWith('_id') || key == 'id') && value == '');

    try {
      await _supabase.from('orders').insert(payload);
    } catch (e) {
      print('SUPABASE_INSERT_ERROR: Failed to insert order.');
      print('Payload: $payload');
      rethrow;
    }
  }
}
