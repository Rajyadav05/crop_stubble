import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path/path.dart' as p;
import '../models/listing_model.dart';
import '../models/listing_image_model.dart';

class ListingRepository {
  final SupabaseClient _supabase;

  ListingRepository(this._supabase);

  Future<ListingModel> createListing(ListingModel listing) async {
    final payload = listing.toJson();
    
    // UUID Defense: Never send empty strings for UUID columns
    if (payload['id'] == '') payload.remove('id');
    if (payload['relisted_from_id'] == '') payload.remove('relisted_from_id');
    
    // Explicit validation before submission
    if (payload['farmer_id'] == null || (payload['farmer_id'] as String).isEmpty) {
      throw Exception('Listing cannot be created: farmer_id is missing or empty.');
    }
    if (payload['field_id'] == null || (payload['field_id'] as String).isEmpty) {
      throw Exception('Listing cannot be created: field_id is missing or empty.');
    }

    try {
      final data = await _supabase
          .from('listings')
          .insert(payload)
          .select()
          .single();
      return ListingModel.fromJson(data);
    } catch (e) {
      // Defensive logging to identify which UUID field is failing
      print('SUPABASE_INSERT_ERROR: Failed to insert listing.');
      print('Payload: $payload');
      print('Error detail: $e');
      rethrow;
    }
  }

  Future<List<ListingModel>> fetchFarmerListings(String farmerId) async {
    final data = await _supabase
        .from('listings')
        .select()
        .eq('farmer_id', farmerId)
        .order('created_at', ascending: false);
    return (data as List).map((e) => ListingModel.fromJson(e)).toList();
  }

  Future<ListingModel> fetchListingById(String id) async {
    final data = await _supabase
        .from('listings')
        .select()
        .eq('id', id)
        .single();
    return ListingModel.fromJson(data);
  }

  Future<ListingModel> updateListing(ListingModel listing) async {
    final data = await _supabase
        .from('listings')
        .update(listing.toJson())
        .eq('id', listing.id)
        .select()
        .single();
    return ListingModel.fromJson(data);
  }

  Future<bool> checkDuplicateListing(String fieldId) async {
    final data = await _supabase
        .from('listings')
        .select('id')
        .eq('field_id', fieldId)
        .inFilter('status', ['pending', 'approved']);
    return (data as List).isNotEmpty;
  }

  Future<ListingImageModel> addListingImage(ListingImageModel image) async {
    final payload = image.toJson();
    if (payload['id'] == '') payload.remove('id');
    
    try {
      final data = await _supabase
          .from('listing_images')
          .insert(payload)
          .select()
          .single();
      return ListingImageModel.fromJson(data);
    } catch (e) {
      print('SUPABASE_INSERT_ERROR: Failed to insert listing image.');
      print('Payload: $payload');
      rethrow;
    }
  }

  Future<List<ListingImageModel>> fetchListingImages(String listingId) async {
    final data = await _supabase
        .from('listing_images')
        .select()
        .eq('listing_id', listingId)
        .order('created_at', ascending: true);
    return (data as List).map((e) => ListingImageModel.fromJson(e)).toList();
  }

  Future<List<String>> uploadListingImages(String farmerId, List<File> imageFiles) async {
    List<String> imageUrls = [];
    const String bucketName = 'listing-images';

    print('STORAGE_DEBUG: Starting upload for farmer: $farmerId, Count: ${imageFiles.length}');

    for (var file in imageFiles) {
      try {
        // 1. Defensive Validation
        if (!file.existsSync()) {
          print('STORAGE_ERROR: File does not exist: ${file.path}');
          continue;
        }

        final int fileSize = file.lengthSync();
        if (fileSize == 0) {
          print('STORAGE_ERROR: File is empty: ${file.path}');
          continue;
        }

        final ext = p.extension(file.path).toLowerCase();
        final mimeType = _getContentType(ext);
        
        // 2. Path Generation (Clean)
        // Ensure no spaces or special characters in filename
        final String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
        final String cleanFilename = '${timestamp}_${p.basename(file.path).replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_')}';
        final String path = '$farmerId/$cleanFilename';

        print('STORAGE_DEBUG: Attempting upload to bucket: $bucketName');
        print('STORAGE_DEBUG: Path: $path');
        print('STORAGE_DEBUG: Size: $fileSize bytes, MIME: $mimeType');

        // 3. Compression
        final compressedBytes = await FlutterImageCompress.compressWithFile(
          file.absolute.path,
          minWidth: 1080,
          minHeight: 1080,
          quality: 75,
        );

        if (compressedBytes == null || compressedBytes.isEmpty) {
          print('STORAGE_ERROR: Compression failed or returned empty bytes for ${file.path}');
          continue;
        }
        
        print('STORAGE_DEBUG: Compressed size: ${compressedBytes.length} bytes');

        // 4. Supabase Upload
        await _supabase.storage.from(bucketName).uploadBinary(
              path,
              compressedBytes,
              fileOptions: FileOptions(
                contentType: mimeType,
                upsert: true, // Use upsert to avoid conflicts during retries
              ),
            );

        // 5. Success Logging & URL Generation
        final publicUrl = _supabase.storage.from(bucketName).getPublicUrl(path);
        print('STORAGE_SUCCESS: Uploaded to $publicUrl');
        imageUrls.add(publicUrl);

      } catch (e) {
        print('STORAGE_EXCEPTION: Failed to upload image ${file.path}');
        print('Error details: $e');
        // We rethrow for the first failure to notify UI, or we could continue to try others.
        throw Exception('Image upload failed: $e');
      }
    }

    return imageUrls;
  }

  String _getContentType(String ext) {
    switch (ext) {
      case '.png':
        return 'image/png';
      case '.jpg':
      case '.jpeg':
      default:
        return 'image/jpeg';
    }
  }

  Future<void> softDeleteListing(String listingId) async {
    // Actually we will delete it for now since we have ON DELETE CASCADE
    // Or we can just set status = 'rejected' or something
    await _supabase.from('listings').delete().eq('id', listingId);
  }
}
