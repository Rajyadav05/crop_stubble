import 'package:flutter/foundation.dart';

import '../models/field_model.dart';
import '../services/field_repository.dart';

/// ChangeNotifier that manages the saved fields list and backend sync.
class FieldsNotifier extends ChangeNotifier {
  // ── State ──────────────────────────────────────────────────────────────────

  List<FieldModel> _fields = [];
  bool _isLoading = false;
  bool _isSaving = false;
  String? _error;

  // Search & Filter state
  String _searchQuery = '';
  String? _cropFilter;
  String _sortOrder = 'Newest'; // 'Newest' or 'Oldest'

  // ── Getters ────────────────────────────────────────────────────────────────

  List<FieldModel> get fields => List.unmodifiable(_fields);
  bool get isLoading => _isLoading;
  bool get isSaving => _isSaving;
  String? get error => _error;
  bool get isEmpty => !_isLoading && _fields.isEmpty;

  String get searchQuery => _searchQuery;
  String? get cropFilter => _cropFilter;
  String get sortOrder => _sortOrder;

  /// Returns unique crop types from the current list of fields
  List<String> get availableCrops {
    final crops = _fields
        .map((f) => f.cropType)
        .where((c) => c != null && c.isNotEmpty)
        .cast<String>()
        .toSet()
        .toList();
    crops.sort();
    return crops;
  }

  /// Returns fields filtered by search query and crop type, and sorted.
  List<FieldModel> get filteredFields {
    var filtered = _fields.where((field) {
      final matchesSearch = field.fieldName
              .toLowerCase()
              .contains(_searchQuery.toLowerCase()) ||
          (field.cropType?.toLowerCase().contains(_searchQuery.toLowerCase()) ??
              false);

      final matchesCrop = _cropFilter == null || field.cropType == _cropFilter;

      return matchesSearch && matchesCrop;
    }).toList();

    filtered.sort((a, b) {
      if (_sortOrder == 'Newest') {
        return b.createdAt.compareTo(a.createdAt);
      } else {
        return a.createdAt.compareTo(b.createdAt);
      }
    });

    return filtered;
  }

  // ── Setters for Filters ────────────────────────────────────────────────────

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setCropFilter(String? crop) {
    _cropFilter = crop;
    notifyListeners();
  }

  void setSortOrder(String order) {
    _sortOrder = order;
    notifyListeners();
  }

  // ── Actions ────────────────────────────────────────────────────────────────

  /// Loads saved fields for a specific farmer from Supabase.
  Future<void> fetchFields(String farmerId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _fields = await FieldRepository.fetchAll(farmerId);
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Saves [field] to Supabase and prepends it to the local list.
  /// Returns `true` on success, `false` on failure.
  Future<bool> saveField(FieldModel field) async {
    _isSaving = true;
    _error = null;
    notifyListeners();

    try {
      final saved = await FieldRepository.save(field);
      _fields = [saved, ..._fields]; // prepend so it appears at top
      _isSaving = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
      _isSaving = false;
      notifyListeners();
      return false;
    }
  }

  /// Updates an existing field's metadata in Supabase and locally.
  Future<bool> updateField(String id, String fieldName, String? cropType) async {
    _isSaving = true;
    _error = null;
    notifyListeners();

    try {
      final updated = await FieldRepository.updateMetadata(id, fieldName, cropType);
      final index = _fields.indexWhere((f) => f.id == id);
      if (index != -1) {
        _fields[index] = updated;
      }
      _isSaving = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
      _isSaving = false;
      notifyListeners();
      return false;
    }
  }

  /// Deletes [field] from Supabase and removes it from the local list.
  Future<void> deleteField(FieldModel field) async {
    try {
      await FieldRepository.delete(field.id);
      _fields = _fields.where((f) => f.id != field.id).toList();
      notifyListeners();
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
    }
  }

  /// Clears any error message.
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
