import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../providers/fields_provider.dart';
import '../../providers/listing_wizard_provider.dart';
import '../../widgets/listings/image_uploader_widget.dart';
import '../../utils/app_constants.dart';
import '../map_screen.dart';

class CreateListingScreen extends ConsumerStatefulWidget {
  const CreateListingScreen({super.key});

  @override
  ConsumerState<CreateListingScreen> createState() =>
      _CreateListingScreenState();
}

class _CreateListingScreenState extends ConsumerState<CreateListingScreen> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextStep(int currentStep) {
    if (currentStep < 3) {
      ref.read(listingWizardProvider.notifier).setStep(currentStep + 1);
      _pageController.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  void _prevStep(int currentStep) {
    if (currentStep > 0) {
      ref.read(listingWizardProvider.notifier).setStep(currentStep - 1);
      _pageController.previousPage(
          duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    } else {
      context.pop();
    }
  }

  Future<void> _submit() async {
    final success =
        await ref.read(listingWizardProvider.notifier).submitListing();
    if (success && mounted) {
      context.go('/dashboard');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Listing published successfully!',
                style: TextStyle(color: Colors.white)),
            backgroundColor: Color(0xFF2E7D32)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(listingWizardProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: const Text('Create Listing',
            style: TextStyle(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => _prevStep(state.currentStep),
        ),
      ),
      body: Column(
        children: [
          _buildProgressIndicator(state.currentStep),
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _Step1CropDetails(onNext: () => _nextStep(state.currentStep)),
                _Step2ImagesQuantity(
                    onNext: () => _nextStep(state.currentStep)),
                _Step3PricingLogistics(
                    onNext: () => _nextStep(state.currentStep)),
                _Step4Review(onSubmit: _submit),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator(int currentStep) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: List.generate(4, (index) {
          final isActive = index <= currentStep;
          return Expanded(
            child: Container(
              height: 4,
              margin: EdgeInsets.only(right: index < 3 ? 8 : 0),
              decoration: BoxDecoration(
                color: isActive ? const Color(0xFF00E676) : Colors.white12,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ── Step 1: Crop & Biomass ───────────────────────────────────────────────────

class _Step1CropDetails extends ConsumerStatefulWidget {
  final VoidCallback onNext;
  const _Step1CropDetails({required this.onNext});

  @override
  ConsumerState<_Step1CropDetails> createState() => _Step1CropDetailsState();
}

class _Step1CropDetailsState extends ConsumerState<_Step1CropDetails> {
  final _biomassController = TextEditingController();
  final _moistureController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final state = ref.read(listingWizardProvider);
    if (state.biomassType.isNotEmpty) {
      _biomassController.text = state.biomassType;
    }
    if (state.moistureLevel > 0) {
      _moistureController.text = state.moistureLevel.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    final fieldsAsync = ref.watch(farmerFieldsProvider);
    final state = ref.watch(listingWizardProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Crop & Biomass Details',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Select the field and specify the type of residue.',
              style: TextStyle(color: Colors.white54, fontSize: 14)),
          const SizedBox(height: 32),
          fieldsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                border: Border.all(color: Colors.redAccent),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Error Loading Fields:',
                      style: TextStyle(
                          color: Colors.redAccent,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('$e', style: const TextStyle(color: Colors.red)),
                ],
              ),
            ),
            data: (fields) {
              if (fields.isEmpty) {
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.1),
                    border: Border.all(color: Colors.orange),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('No Fields Found',
                          style: TextStyle(
                              color: Colors.orange,
                              fontWeight: FontWeight.bold,
                              fontSize: 16)),
                      const SizedBox(height: 8),
                      const Text(
                          'You haven\'t created any fields yet. Create a field first to start listing biomass.',
                          style: TextStyle(color: Colors.white70)),
                      const SizedBox(height: 12),
                      ElevatedButton.icon(
                        onPressed: () => context.go('/home'),
                        icon: const Icon(Icons.add),
                        label: const Text('Create Your First Field'),
                      ),
                    ],
                  ),
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildDropdown(
                    value: state.selectedField,
                    items: fields,
                    hint: 'Select Field Location',
                    onChanged: (f) => ref
                        .read(listingWizardProvider.notifier)
                        .updateCropDetails(field: f),
                    itemBuilder: (f) => f.fieldName,
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const MapScreen()),
                        );
                        // Refresh the fields list after successfully returning from MapScreen
                        ref.invalidate(farmerFieldsProvider);
                      },
                      icon: const Icon(Icons.add_location_alt_rounded,
                          color: Color(0xFF00E676), size: 18),
                      label: const Text(
                        '+ Map New Field',
                        style: TextStyle(
                          color: Color(0xFF00E676),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 20),
          _buildDropdown<String>(
            value: state.cropType.isEmpty ? null : state.cropType,
            items: AppConstants.biomassRates.keys.toList(),
            hint: 'Select Crop Type',
            onChanged: (c) => ref
                .read(listingWizardProvider.notifier)
                .updateCropDetails(cropType: c),
            itemBuilder: (c) => c,
          ),
          const SizedBox(height: 20),
          _buildTextField(
            controller: _biomassController,
            label: 'Biomass Type (e.g. Wheat Straw, Paddy Stubble)',
            onChanged: (v) => ref
                .read(listingWizardProvider.notifier)
                .updateCropDetails(biomassType: v),
          ),
          const SizedBox(height: 20),
          _buildTextField(
            controller: _moistureController,
            label: 'Estimated Moisture Level (%)',
            keyboardType: TextInputType.number,
            onChanged: (v) => ref
                .read(listingWizardProvider.notifier)
                .updateCropDetails(moistureLevel: double.tryParse(v) ?? 0.0),
          ),
          const SizedBox(height: 20),
          _buildDatePicker(
            label: 'Harvest Date',
            value: state.harvestDate,
            onTap: () async {
              final date = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime.now().subtract(const Duration(days: 365)),
                lastDate: DateTime.now().add(const Duration(days: 30)),
              );
              if (date != null) {
                ref
                    .read(listingWizardProvider.notifier)
                    .updateCropDetails(harvestDate: date);
              }
            },
          ),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed:
                state.selectedField != null && state.cropType.isNotEmpty && state.biomassType.isNotEmpty
                    ? widget.onNext
                    : null,
            style: _primaryButtonStyle(),
            child: const Text('Next: Images & Quantity'),
          ),
        ],
      ),
    );
  }
}

// ── Step 2: Images & Quantity ────────────────────────────────────────────────

class _Step2ImagesQuantity extends ConsumerStatefulWidget {
  final VoidCallback onNext;
  const _Step2ImagesQuantity({required this.onNext});

  @override
  ConsumerState<_Step2ImagesQuantity> createState() =>
      _Step2ImagesQuantityState();
}

class _Step2ImagesQuantityState extends ConsumerState<_Step2ImagesQuantity> {
  final _quantityController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final state = ref.read(listingWizardProvider);
    if (state.residueQuantity > 0) {
      _quantityController.text = state.residueQuantity.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(listingWizardProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Quantity & Visuals',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Upload clear photos of the bundled or loose residue.',
              style: TextStyle(color: Colors.white54, fontSize: 14)),
          const SizedBox(height: 32),
          _buildTextField(
            controller: _quantityController,
            label: 'Available Quantity (Tonnes)',
            keyboardType: TextInputType.number,
            onChanged: (v) => ref
                .read(listingWizardProvider.notifier)
                .updateCropDetails(residueQuantity: double.tryParse(v) ?? 0.0),
          ),
          const SizedBox(height: 32),
          const Text('Upload Images',
              style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ImageUploaderWidget(
            images: state.images,
            onAddImage: (img) =>
                ref.read(listingWizardProvider.notifier).addImage(img),
            onRemoveImage: (idx) =>
                ref.read(listingWizardProvider.notifier).removeImage(idx),
          ),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: state.residueQuantity > 0 && state.images.isNotEmpty
                ? widget.onNext
                : null,
            style: _primaryButtonStyle(),
            child: const Text('Next: AI Pricing & Logistics'),
          ),
        ],
      ),
    );
  }
}

// ── Step 3: AI Pricing & Logistics ───────────────────────────────────────────

class _Step3PricingLogistics extends ConsumerStatefulWidget {
  final VoidCallback onNext;
  const _Step3PricingLogistics({required this.onNext});

  @override
  ConsumerState<_Step3PricingLogistics> createState() =>
      _Step3PricingLogisticsState();
}

class _Step3PricingLogisticsState
    extends ConsumerState<_Step3PricingLogistics> {
  final _priceController = TextEditingController();
  final _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final state = ref.read(listingWizardProvider);
    if (state.expectedPrice > 0) {
      _priceController.text = state.expectedPrice.toString();
    }
    if (state.notes.isNotEmpty) _notesController.text = state.notes;
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(listingWizardProvider);
    // Simulate AI suggestion calculation based on quantity
    final aiSuggestedPrice =
        state.residueQuantity * 2500.0; // dummy logic for UI demonstration

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Pricing & Logistics',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Set your expected price and pickup preferences.',
              style: TextStyle(color: Colors.white54, fontSize: 14)),
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF69F0AE).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                  color: const Color(0xFF69F0AE).withValues(alpha: 0.3)),
            ),
            child: Column(
              children: [
                const Row(
                  children: [
                    Icon(Icons.auto_awesome,
                        color: Color(0xFF69F0AE), size: 20),
                    SizedBox(width: 8),
                    Text('AI Price Suggestion',
                        style: TextStyle(
                            color: Color(0xFF69F0AE),
                            fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 12),
                Text('₹${aiSuggestedPrice.toStringAsFixed(0)}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                const Text('Based on current market demand in your district',
                    style: TextStyle(color: Colors.white54, fontSize: 12),
                    textAlign: TextAlign.center),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildTextField(
            controller: _priceController,
            label: 'Your Expected Price (Total ₹)',
            keyboardType: TextInputType.number,
            onChanged: (v) => ref
                .read(listingWizardProvider.notifier)
                .updateLogistics(expectedPrice: double.tryParse(v) ?? 0.0),
          ),
          const SizedBox(height: 20),
          _buildDatePicker(
            label: 'Available for Pickup From',
            value: state.pickupDate,
            onTap: () async {
              final date = await showDatePicker(
                context: context,
                initialDate: DateTime.now().add(const Duration(days: 1)),
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 30)),
              );
              if (date != null) {
                ref
                    .read(listingWizardProvider.notifier)
                    .updateLogistics(pickupDate: date);
              }
            },
          ),
          const SizedBox(height: 20),
          SwitchListTile(
            title: const Text('Storage Available',
                style: TextStyle(color: Colors.white)),
            subtitle: const Text(
                'Can you store this residue if pickup is delayed?',
                style: TextStyle(color: Colors.white54, fontSize: 12)),
            value: state.storageAvailability,
            activeThumbColor: const Color(0xFF00E676),
            contentPadding: EdgeInsets.zero,
            onChanged: (v) => ref
                .read(listingWizardProvider.notifier)
                .updateLogistics(storageAvailability: v),
          ),
          const SizedBox(height: 20),
          _buildTextField(
            controller: _notesController,
            label: 'Logistics Notes (Optional)',
            maxLines: 3,
            onChanged: (v) => ref
                .read(listingWizardProvider.notifier)
                .updateLogistics(notes: v),
          ),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: state.expectedPrice > 0 && state.pickupDate != null
                ? widget.onNext
                : null,
            style: _primaryButtonStyle(),
            child: const Text('Review Listing'),
          ),
        ],
      ),
    );
  }
}

// ── Step 4: Review & Publish ─────────────────────────────────────────────────

class _Step4Review extends ConsumerWidget {
  final VoidCallback onSubmit;
  const _Step4Review({required this.onSubmit});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(listingWizardProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Review & Publish',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1a1a1a),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSummaryRow(
                    'Field', state.selectedField?.fieldName ?? 'Unknown'),
                _buildSummaryRow('Biomass', state.biomassType),
                _buildSummaryRow('Quantity', '${state.residueQuantity} Tonnes'),
                _buildSummaryRow('Expected Price',
                    '₹${state.expectedPrice.toStringAsFixed(0)}',
                    isHighlight: true),
                _buildSummaryRow(
                    'Pickup',
                    state.pickupDate != null
                        ? DateFormat.yMMMd().format(state.pickupDate!)
                        : 'N/A'),
                _buildSummaryRow('Storage',
                    state.storageAvailability ? 'Available' : 'Not Available'),
                const SizedBox(height: 12),
                Text('${state.images.length} Images Attached',
                    style: const TextStyle(
                        color: Color(0xFF00E676), fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          if (state.error != null) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: Colors.redAccent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8)),
              child: Text(state.error!,
                  style: const TextStyle(color: Colors.redAccent)),
            ),
          ],
          const SizedBox(height: 40),
          state.isSubmitting
              ? const Center(
                  child: CircularProgressIndicator(color: Color(0xFF00E676)))
              : ElevatedButton(
                  onPressed: onSubmit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00E676),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 8,
                    shadowColor: const Color(0xFF00E676).withValues(alpha: 0.5),
                  ),
                  child: const Text('Publish Listing',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value,
      {bool isHighlight = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white54)),
          Text(value,
              style: TextStyle(
                  color: isHighlight ? const Color(0xFF69F0AE) : Colors.white,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// ── Shared UI Helpers ────────────────────────────────────────────────────────

Widget _buildTextField({
  required TextEditingController controller,
  required String label,
  TextInputType? keyboardType,
  int maxLines = 1,
  required Function(String) onChanged,
}) {
  return TextField(
    controller: controller,
    keyboardType: keyboardType,
    maxLines: maxLines,
    onChanged: onChanged,
    style: const TextStyle(color: Colors.white),
    decoration: InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white54),
      filled: true,
      fillColor: const Color(0xFF1a1a1a),
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF00E676))),
    ),
  );
}

Widget _buildDropdown<T>({
  required T? value,
  required List<T> items,
  required String hint,
  required Function(T?) onChanged,
  required String Function(T) itemBuilder,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.circular(12)),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<T>(
        value: value,
        hint: Text(hint, style: const TextStyle(color: Colors.white54)),
        dropdownColor: const Color(0xFF1a1a1a),
        isExpanded: true,
        icon: const Icon(Icons.arrow_drop_down, color: Colors.white54),
        items: items
            .map((i) => DropdownMenuItem(
                value: i,
                child: Text(itemBuilder(i),
                    style: const TextStyle(color: Colors.white))))
            .toList(),
        onChanged: onChanged,
      ),
    ),
  );
}

Widget _buildDatePicker({
  required String label,
  required DateTime? value,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(12),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
          color: const Color(0xFF1a1a1a),
          borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(color: Colors.white54, fontSize: 12)),
              const SizedBox(height: 4),
              Text(
                  value != null
                      ? DateFormat.yMMMd().format(value)
                      : 'Select Date',
                  style: TextStyle(
                      color: value != null ? Colors.white : Colors.white38,
                      fontSize: 16)),
            ],
          ),
          const Icon(Icons.calendar_today_rounded,
              color: Color(0xFF00E676), size: 20),
        ],
      ),
    ),
  );
}

ButtonStyle _primaryButtonStyle() {
  return ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFF00E676),
    foregroundColor: Colors.black,
    padding: const EdgeInsets.symmetric(vertical: 16),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    disabledBackgroundColor: const Color(0xFF1a1a1a),
    disabledForegroundColor: Colors.white38,
  );
}
