import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/field_model.dart';

/// Data-access layer for the `fields` Supabase table.
/// All methods throw descriptive [Exception]s on failure so that callers
/// (i.e. [FieldsNotifier]) can surface user-friendly error messages.
class FieldRepository {
  FieldRepository._();

  static final SupabaseClient _client = Supabase.instance.client;
  static const String _table = 'fields';

  // ── Read ───────────────────────────────────────────────────────────────────

  /// Fetches saved fields for a specific farmer ordered by most-recently created first.
  static Future<List<FieldModel>> fetchAll(String farmerId) async {
    try {
      final response = await _client
          .from(_table)
          .select()
          .eq('farmer_id', farmerId)
          .order('created_at', ascending: false);

      return (response as List)
          .map((row) => FieldModel.fromJson(row))
          .toList();
    } on PostgrestException catch (e) {
      throw Exception('Failed to load fields: ${e.message}');
    } catch (e) {
      throw Exception('Network error while loading fields. Check connection.');
    }
  }

  // ── Write ──────────────────────────────────────────────────────────────────

  /// Inserts a new field record and returns the saved [FieldModel] with its
  /// server-generated `id` and `created_at`.
  static Future<FieldModel> save(FieldModel field) async {
    final payload = field.toInsertJson();
    
    // UUID Defense: farmer_id must be a valid UUID or null, never ""
    if (payload['farmer_id'] == '') {
      throw Exception('Field cannot be saved: farmer_id is an empty string.');
    }
    if (payload['farmer_id'] == null) {
      throw Exception('Field cannot be saved: farmer_id is missing.');
    }

    try {
      final response = await _client
          .from(_table)
          .insert(payload)
          .select()
          .single();

      return FieldModel.fromJson(response);
    } on PostgrestException catch (e) {
      print('SUPABASE_INSERT_ERROR: Failed to insert field.');
      print('Payload: $payload');
      throw Exception('Failed to save field: ${e.message}');
    } catch (e) {
      throw Exception('Network error while saving. Check connection.');
    }
  }

  // ── Update ─────────────────────────────────────────────────────────────────

  /// Updates only the [fieldName] and [cropType] for a specific field.
  static Future<FieldModel> updateMetadata(
      String id, String fieldName, String? cropType) async {
    try {
      final response = await _client
          .from(_table)
          .update({
            'field_name': fieldName,
            'crop_type': cropType,
          })
          .eq('id', id)
          .select()
          .single();

      return FieldModel.fromJson(response);
    } on PostgrestException catch (e) {
      throw Exception('Failed to update field: ${e.message}');
    } catch (e) {
      throw Exception('Network error while updating. Check connection.');
    }
  }

  // ── Delete ─────────────────────────────────────────────────────────────────

  /// Permanently deletes a field by its [id].
  static Future<void> delete(String id) async {
    try {
      await _client.from(_table).delete().eq('id', id);
    } on PostgrestException catch (e) {
      throw Exception('Failed to delete field: ${e.message}');
    } catch (e) {
      throw Exception('Network error while deleting. Check connection.');
    }
  }
}
