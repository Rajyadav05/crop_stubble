import 'dart:io';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path/path.dart' as p;
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/farmer_model.dart';

/// Service for farmer profile DB operations and image uploads.
/// All queries target the `farmers` table using the Supabase Auth UID as the key.
class FarmerService {
  final SupabaseClient _supabase;

  FarmerService(this._supabase);

  // ── Profile CRUD ─────────────────────────────────────────────────────────

  /// Fetch farmer profile by their auth UID.
  Future<Farmer?> fetchProfile(String authUid) async {
    try {
      // New schema may store the Supabase auth UID in `farmers.user_id`.
      // Try matching `user_id` first, then fall back to `id` to remain compatible.
      print('[FARMER_SERVICE] Looking up farmer by auth UID: $authUid');
      final data = await _supabase
          .from('farmers')
          .select()
          .or('user_id.eq.$authUid,id.eq.$authUid')
          .maybeSingle();

      if (data == null) {
        print('[FARMER_SERVICE] No farmer row found for auth UID: $authUid');
        return null;
      }
      print(
          '[FARMER_SERVICE] Found farmer row: ${data['id']} (user_id: ${data['user_id']})');
      return Farmer.fromJson(data);
    } catch (e) {
      print('[FARMER_SERVICE] Error fetching profile: $e');
      throw Exception('Failed to fetch profile: $e');
    }
  }

  /// Fetch any farmer by ID — used by admin review screens.
  Future<Farmer> getFarmerById(String farmerId) async {
    try {
      final data = await _supabase
          .from('farmers')
          .select()
          .eq('id', farmerId)
          .maybeSingle();

      if (data == null) {
        throw Exception('Farmer not found for id: $farmerId');
      }

      return Farmer.fromJson(data);
    } catch (e) {
      throw Exception('Failed to fetch farmer: $e');
    }
  }

  /// Create the initial farmer profile row after Supabase Auth sign-up.
  Future<Farmer> createProfile(Farmer farmer) async {
    try {
      final data = await _supabase
          .from('farmers')
          .insert(farmer.toInsertJson())
          .select()
          .single();
      return Farmer.fromJson(data);
    } catch (e) {
      throw Exception('Failed to create profile: $e');
    }
  }

  /// Update an existing farmer profile (onboarding completion, edit profile).
  Future<Farmer> updateProfile(Farmer farmer) async {
    try {
      final data = await _supabase
          .from('farmers')
          .update(farmer.toUpdateJson())
          .eq('id', farmer.id)
          .select()
          .single();
      return Farmer.fromJson(data);
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }

  // ── Image Upload ─────────────────────────────────────────────────────────

  /// Compress and upload a profile image to Supabase Storage.
  Future<String> uploadProfileImage(String authUid, File imageFile) async {
    try {
      final ext = p.extension(imageFile.path).replaceFirst('.', '');
      final compressFormat =
          ext.toLowerCase() == 'png' ? CompressFormat.png : CompressFormat.jpeg;

      final compressedBytes = await FlutterImageCompress.compressWithFile(
        imageFile.absolute.path,
        minWidth: 400,
        minHeight: 400,
        quality: 75,
        format: compressFormat,
      );

      if (compressedBytes == null) throw Exception('Image compression failed');

      final fileName = 'profile_$authUid.${ext.isEmpty ? 'jpg' : ext}';
      final storagePath = 'profiles/$fileName';

      await _supabase.storage.from('profile-images').uploadBinary(
            storagePath,
            compressedBytes,
            fileOptions: const FileOptions(upsert: true),
          );

      return _supabase.storage.from('profile-images').getPublicUrl(storagePath);
    } catch (e) {
      throw Exception('Image upload failed: $e');
    }
  }
}
