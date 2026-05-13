import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/field_model.dart';
import '../models/listing_model.dart';
import 'listing_provider.dart';
import '../providers/auth_provider.dart';

class ListingWizardState {
  final int currentStep;
  final FieldModel? selectedField;
  final String cropType;
  final String biomassType;
  final double moistureLevel;
  final double residueQuantity;
  final DateTime? harvestDate;

  final List<File> images;

  final double expectedPrice;
  final DateTime? pickupDate;
  final bool storageAvailability;
  final String notes;

  final bool isSubmitting;
  final String? error;

  ListingWizardState({
    this.currentStep = 0,
    this.selectedField,
    this.cropType = '',
    this.biomassType = '',
    this.moistureLevel = 0.0,
    this.residueQuantity = 0.0,
    this.harvestDate,
    this.images = const [],
    this.expectedPrice = 0.0,
    this.pickupDate,
    this.storageAvailability = false,
    this.notes = '',
    this.isSubmitting = false,
    this.error,
  });

  ListingWizardState copyWith({
    int? currentStep,
    FieldModel? selectedField,
    String? cropType,
    String? biomassType,
    double? moistureLevel,
    double? residueQuantity,
    DateTime? harvestDate,
    List<File>? images,
    double? expectedPrice,
    DateTime? pickupDate,
    bool? storageAvailability,
    String? notes,
    bool? isSubmitting,
    String? error,
  }) {
    return ListingWizardState(
      currentStep: currentStep ?? this.currentStep,
      selectedField: selectedField ?? this.selectedField,
      cropType: cropType ?? this.cropType,
      biomassType: biomassType ?? this.biomassType,
      moistureLevel: moistureLevel ?? this.moistureLevel,
      residueQuantity: residueQuantity ?? this.residueQuantity,
      harvestDate: harvestDate ?? this.harvestDate,
      images: images ?? this.images,
      expectedPrice: expectedPrice ?? this.expectedPrice,
      pickupDate: pickupDate ?? this.pickupDate,
      storageAvailability: storageAvailability ?? this.storageAvailability,
      notes: notes ?? this.notes,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      error: error, // Can be null to clear
    );
  }
}

class ListingWizardNotifier extends StateNotifier<ListingWizardState> {
  final Ref _ref;

  ListingWizardNotifier(this._ref) : super(ListingWizardState());

  void setStep(int step) {
    state = state.copyWith(currentStep: step, error: null);
  }

  double _calculateQuantity(FieldModel? field, String cropType) {
    if (field == null) return 0.0;
    
    // Default multiplier
    double multiplier = 2.0;
    
    final lowerCrop = cropType.toLowerCase();
    if (lowerCrop.contains('wheat')) {
      multiplier = 2.5;
    } else if (lowerCrop.contains('rice') || lowerCrop.contains('paddy')) {
      multiplier = 3.0;
    } else if (lowerCrop.contains('sugarcane')) {
      multiplier = 10.0;
    } else if (lowerCrop.contains('cotton')) {
      multiplier = 1.5;
    }
    
    return field.areaAcres * multiplier;
  }

  void updateCropDetails({
    FieldModel? field,
    String? cropType,
    String? biomassType,
    double? moistureLevel,
    double? residueQuantity,
    DateTime? harvestDate,
  }) {
    final newField = field ?? state.selectedField;
    final newCropType = cropType ?? state.cropType;
    
    // Auto-calculate quantity if field or crop type changes
    final calculatedQuantity = (field != null || cropType != null) 
        ? _calculateQuantity(newField, newCropType) 
        : (residueQuantity ?? state.residueQuantity);

    state = state.copyWith(
      selectedField: newField,
      cropType: newCropType,
      biomassType: biomassType ?? state.biomassType,
      moistureLevel: moistureLevel ?? state.moistureLevel,
      residueQuantity: calculatedQuantity,
      harvestDate: harvestDate ?? state.harvestDate,
      error: null,
    );
  }

  void addImage(File image) {
    state = state.copyWith(images: [...state.images, image], error: null);
  }

  void removeImage(int index) {
    final updated = List<File>.from(state.images)..removeAt(index);
    state = state.copyWith(images: updated, error: null);
  }

  void updateLogistics({
    double? expectedPrice,
    DateTime? pickupDate,
    bool? storageAvailability,
    String? notes,
  }) {
    state = state.copyWith(
      expectedPrice: expectedPrice ?? state.expectedPrice,
      pickupDate: pickupDate ?? state.pickupDate,
      storageAvailability: storageAvailability ?? state.storageAvailability,
      notes: notes ?? state.notes,
      error: null,
    );
  }

  Future<bool> submitListing() async {
    state = state.copyWith(isSubmitting: true, error: null);

    try {
      // Use existing app session (currentUserProvider) to get farmer id
      final user = _ref.read(currentUserProvider);
      print('[LISTING_WIZARD] session user exists: ${user != null}');
      if (user == null) throw Exception('User not logged in');
      final farmerId = user['id'] as String? ?? '';
      if (farmerId.isEmpty) throw Exception('Farmer id missing in session');
      print('[LISTING_WIZARD] Resolved farmer.id from session: $farmerId');
      if (state.selectedField == null) throw Exception('No field selected');

      final listing = ListingModel(
        id: '',
        farmerId: farmerId,
        fieldId: state.selectedField!.id,
        cropType: state.cropType.isNotEmpty ? state.cropType : 'Unknown',
        biomassType: state.biomassType,
        residueQuantity: state.residueQuantity,
        moistureLevel: state.moistureLevel,
        expectedPrice: state.expectedPrice,
        estimatedMarketPrice: state.expectedPrice, // Or fetch from AI logic
        harvestDate: state.harvestDate,
        pickupDate: state.pickupDate,
        storageAvailability: state.storageAvailability,
        notes: state.notes,
        status: ListingStatus.pending,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      final success = await _ref
          .read(listingNotifierProvider.notifier)
          .createListingWithImages(
            listing: listing,
            images: state.images,
          );

      if (success) {
        state = state.copyWith(isSubmitting: false);
        return true;
      } else {
        final errorMsg = _ref.read(listingNotifierProvider).error?.toString() ??
            'Failed to submit listing';
        state = state.copyWith(isSubmitting: false, error: errorMsg);
        return false;
      }
    } catch (e) {
      state = state.copyWith(isSubmitting: false, error: e.toString());
      return false;
    }
  }

  void reset() {
    state = ListingWizardState();
  }
}

final listingWizardProvider = StateNotifierProvider.autoDispose<
    ListingWizardNotifier, ListingWizardState>((ref) {
  return ListingWizardNotifier(ref);
});
