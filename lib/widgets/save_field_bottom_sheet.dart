import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart' as legacy;

import '../models/field_model.dart';
import '../providers/auth_provider.dart';
import '../providers/fields_notifier.dart';
import '../providers/tracking_notifier.dart';
import '../utils/app_constants.dart';

class SaveFieldBottomSheet extends ConsumerStatefulWidget {
  const SaveFieldBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const SaveFieldBottomSheet(),
    );
  }

  @override
  ConsumerState<SaveFieldBottomSheet> createState() => _SaveFieldBottomSheetState();
}

class _SaveFieldBottomSheetState extends ConsumerState<SaveFieldBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  String? _selectedCrop;

  bool _isSaving = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    // Using legacy provider for Phase 1 components
    final tracking = legacy.Provider.of<TrackingNotifier>(context, listen: false);
    final fieldsNotifier = legacy.Provider.of<FieldsNotifier>(context, listen: false);
    
    // Using Riverpod for current user session
    final user = ref.read(currentUserProvider);

    if (tracking.fieldPoints.isEmpty || tracking.fieldArea == null || user == null || user['id'] == null) {
      setState(() => _isSaving = false);
      String errorMsg = 'An error occurred.';
      if (user == null || user['id'] == null) {
        errorMsg = 'User session invalid. Please log out and log in again.';
      } else if (tracking.fieldPoints.isEmpty) {
        errorMsg = 'No field points recorded.';
      } else if (tracking.fieldArea == null) {
        errorMsg = 'Field area not calculated.';
      }
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMsg))
      );
      return;
    }

    final newField = FieldModel(
      id: '', // Will be assigned by Supabase
      farmerId: user['id'] as String,
      fieldName: _nameController.text.trim(),
      cropType: _selectedCrop,
      areaSqMeters: tracking.fieldArea!.squareMeters,
      areaAcres: tracking.fieldArea!.acres,
      areaHectares: tracking.fieldArea!.hectares,
      coordinates: tracking.fieldPoints,
      createdAt: DateTime.now(), // Will be overwritten by Supabase
    );

    final success = await fieldsNotifier.saveField(newField);

    if (!mounted) return;

    setState(() => _isSaving = false);

    if (success) {
      Navigator.pop(context); // Close bottom sheet
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Field saved successfully!'),
          backgroundColor: Color(0xFF2E7D32),
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.of(context).pop(); 
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(fieldsNotifier.error ?? 'Failed to save field'),
          backgroundColor: const Color(0xFFB71C1C),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Determine bottom padding for keyboard
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      margin: const EdgeInsets.all(16),
      padding: EdgeInsets.fromLTRB(24, 24, 24, 24 + bottomInset),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a2e),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFF4CAF50).withValues(alpha: 0.3),
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Row(
              children: [
                Icon(Icons.save_rounded, color: Color(0xFF69F0AE)),
                SizedBox(width: 8),
                Text(
                  'Save Mapped Field',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _nameController,
              enabled: !_isSaving,
              style: const TextStyle(color: Colors.white),
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: 'Field Name (Required)',
                labelStyle: const TextStyle(color: Colors.white70),
                prefixIcon: const Icon(Icons.edit_location_alt_rounded,
                    color: Colors.white54),
                filled: true,
                fillColor: Colors.white.withValues(alpha: 0.05),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFF69F0AE)),
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a field name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButtonFormField<String>(
                  value: _selectedCrop,
                  decoration: const InputDecoration(
                    labelText: 'Crop Type (Required)',
                    labelStyle: TextStyle(color: Colors.white70),
                    prefixIcon: Icon(Icons.eco_rounded, color: Colors.white54),
                    border: InputBorder.none,
                  ),
                  dropdownColor: const Color(0xFF1a1a2e),
                  items: AppConstants.biomassRates.keys.map((c) => DropdownMenuItem(
                    value: c,
                    child: Text(c, style: const TextStyle(color: Colors.white)),
                  )).toList(),
                  onChanged: (c) => setState(() => _selectedCrop = c),
                  validator: (value) => value == null ? 'Please select a crop' : null,
                ),
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              height: 54,
              child: ElevatedButton(
                onPressed: _isSaving ? null : _handleSave,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: _isSaving
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        'Save Field',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
