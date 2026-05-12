import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/field_model.dart';
import '../services/field_repository.dart';
import 'auth_provider.dart';

final farmerFieldsProvider = FutureProvider<List<FieldModel>>((ref) async {
  // Use ref.watch so the provider correctly rebuilds when session loads
  final user = ref.watch(currentUserProvider);
  print('[FIELDS_PROVIDER] session user exists: ${user != null}');
  
  if (user == null) {
    return <FieldModel>[];
  }

  final farmerId = user['id'] as String?;
  final userId = user['user_id'] as String?;
  final authUid = Supabase.instance.client.auth.currentUser?.id;

  if ((farmerId == null || farmerId.isEmpty) && 
      (userId == null || userId.isEmpty) && 
      (authUid == null || authUid.isEmpty)) {
    print('[FIELDS_PROVIDER] Invalid farmer id in session: $user');
    return <FieldModel>[];
  }

  try {
    // Determine the ID to use based on available session data
    final targetId = farmerId ?? userId ?? authUid ?? '';
    
    final fields = await FieldRepository.fetchAll(targetId);
    print('[FIELDS_PROVIDER] Fetched ${fields.length} fields');
    return fields;
  } catch (e) {
    print('[FIELDS_PROVIDER] Error fetching fields: $e');
    rethrow;
  }
});
