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
      // Debug Log: Starting query
      print(
          '[FIELD_REPOSITORY] Querying fields table WHERE farmer_id = $farmerId OR user_id = $farmerId');

      final response = await _client
          .from(_table)
          .select()
          .or('farmer_id.eq.$farmerId,user_id.eq.$farmerId')
          .order('created_at', ascending: false);

      // Debug Log: Query response
      if (response is List) {
        print(
            '[FIELD_REPOSITORY] Query returned ${response.length} rows');

        if (response.isEmpty) {
          print(
              '[FIELD_REPOSITORY] ⚠️ WARNING: No fields found for ID: $farmerId');
          print('[FIELD_REPOSITORY] This could mean:');
          print('[FIELD_REPOSITORY]   1. Farmer has no fields created yet');
          print(
              '[FIELD_REPOSITORY]   2. Farmer ID is incorrect or not linked to any fields');
          print('[FIELD_REPOSITORY]   3. Database relationship is broken');
        }

        return response.map((row) {
          if (row is Map<String, dynamic>) {
            return FieldModel.fromJson(row);
          }
          return null;
        }).where((e) => e != null).cast<FieldModel>().toList();
      }

      print('[FIELD_REPOSITORY] ⚠️ WARNING: Unexpected response type: ${response.runtimeType}');
      return [];
    } on PostgrestException catch (e) {
      print('[FIELD_REPOSITORY] PostgreSQL Error: ${e.message}');
      throw Exception('Failed to load fields: ${e.message}');
    } catch (e) {
      print('[FIELD_REPOSITORY] Unexpected error while loading fields: $e');
      throw Exception('Network error while loading fields');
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
      final response =
          await _client.from(_table).insert(payload).select().single();

      return FieldModel.fromJson(response);
    } on PostgrestException catch (e) {
      print('SUPABASE_INSERT_ERROR: Failed to insert field.');
      print('Payload: $payload');
      throw Exception('Failed to save field: ${e.message}');
    } catch (e) {
      print('Unexpected error while saving field: $e');
      throw Exception('Failed to save field: $e');
    }
  }

  // ── Update ─────────────────────────────────────────────────────────────────

  /// Updates only the [fieldName] for a specific field.
  static Future<FieldModel> updateMetadata(
      String id, String fieldName, String? cropType) async {
    try {
      final response = await _client
          .from(_table)
          .update({
            'field_name': fieldName,
          })
          .eq('id', id)
          .select()
          .single();

      return FieldModel.fromJson(response);
    } on PostgrestException catch (e) {
      print('Postgres error while updating field: ${e.message}');
      throw Exception('Failed to update field: ${e.message}');
    } catch (e) {
      print('Unexpected error while updating field: $e');
      throw Exception('Failed to update field: $e');
    }
  }

  // ── Delete ─────────────────────────────────────────────────────────────────

  /// Permanently deletes a field by its [id].
  static Future<void> delete(String id) async {
    try {
      await _client.from(_table).delete().eq('id', id);
    } on PostgrestException catch (e) {
      print('Postgres error while deleting field: ${e.message}');
      throw Exception('Failed to delete field: ${e.message}');
    } catch (e) {
      print('Unexpected error while deleting field: $e');
      throw Exception('Failed to delete field: $e');
    }
  }
}
