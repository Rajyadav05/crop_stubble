import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/field_model.dart';
import '../../providers/fields_provider.dart';
import '../../providers/pricing_provider.dart';
import '../../utils/app_constants.dart';
import '../../widgets/pricing_breakdown_card.dart';
import '../../core/localization/localization_helper.dart';

class PricingEstimationScreen extends ConsumerStatefulWidget {
  const PricingEstimationScreen({super.key});

  @override
  ConsumerState<PricingEstimationScreen> createState() =>
      _PricingEstimationScreenState();
}

class _PricingEstimationScreenState
    extends ConsumerState<PricingEstimationScreen> {
  FieldModel? _selectedField;
  String? _selectedCrop;
  final _tonnesController = TextEditingController();
  double _distanceKm = 0.0;

  @override
  void dispose() {
    _tonnesController.dispose();
    super.dispose();
  }

  void _onFieldSelected(FieldModel field) {
    setState(() {
      _selectedField = field;

      // Ensure the crop type is supported by our rule engine (AppConstants)
      if (field.cropType != null &&
          AppConstants.biomassRates.containsKey(field.cropType)) {
        _selectedCrop = field.cropType;
      } else {
        _selectedCrop = null;
      }

      final cropFactor = AppConstants.residueFactors[_selectedCrop] ?? 2.5;
      _tonnesController.text =
          (field.areaAcres * cropFactor).toStringAsFixed(1);

      // Calculate distance to demo industry
      if (field.coordinates.isNotEmpty) {
        final fieldCenter = field.coordinates.first; // Simplified
        _distanceKm = ref.read(pricingServiceProvider).calculateDistance(
              fieldCenter.latitude,
              fieldCenter.longitude,
              AppConstants.demoIndustryLat,
              AppConstants.demoIndustryLng,
            );
      }
    });
  }

  void _calculate() {
    if (_selectedField == null) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.pleaseSelectField)));
      return;
    }
    if (_selectedCrop == null) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.pleaseSelectCropType)));
      return;
    }

    final tonnes = double.tryParse(_tonnesController.text) ?? 0.0;
    if (tonnes <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(context.l10n.pleaseEnterValidWeight)));
      return;
    }

    ref.read(pricingNotifierProvider.notifier).calculate(
          fieldId: _selectedField!.id,
          cropType: _selectedCrop!,
          tonnes: tonnes,
          distance: _distanceKm,
        );
  }

  Future<void> _save() async {
    final success = await ref.read(pricingNotifierProvider.notifier).save();
    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.estimationSaved)),
      );
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final fieldsAsync = ref.watch(farmerFieldsProvider);
    final estimationAsync = ref.watch(pricingNotifierProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: Text(context.l10n.priceEstimation),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildSectionTitle(context.l10n.selectFieldStep),
            fieldsAsync.when(
              data: (fields) => _buildFieldSelector(fields),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) =>
                  Text(context.l10n.error(e.toString()), style: const TextStyle(color: Colors.red)),
            ),
            const SizedBox(height: 24),
            if (_selectedField != null) ...[
              _buildSectionTitle(context.l10n.confirmDetailsStep),
              _buildCropDropdown(),
              const SizedBox(height: 16),
              _buildTonnesInput(),
              const SizedBox(height: 16),
              _buildDistanceInfo(),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: _calculate,
                icon: const Icon(Icons.calculate_rounded),
                label: Text(context.l10n.calculateEarnings),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: const Color(0xFF00E676),
                  foregroundColor: Colors.black,
                ),
              ),
            ],
            const SizedBox(height: 32),
            estimationAsync.when(
              data: (estimation) => estimation != null
                  ? PricingBreakdownCard(
                      estimation: estimation,
                      onSave: _save,
                    )
                  : const SizedBox.shrink(),
              loading: () => const Center(
                  child: CircularProgressIndicator(color: Color(0xFF00E676))),
              error: (e, _) => _buildErrorState(e.toString()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2),
      ),
    );
  }

  Widget _buildFieldSelector(List<FieldModel> fields) {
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
            Text(context.l10n.noFieldsFound,
                style: const TextStyle(
                    color: Colors.orange,
                    fontWeight: FontWeight.bold,
                    fontSize: 16)),
            const SizedBox(height: 8),
            Text(
                context.l10n.createYourFirstField, // Using the same text for simplicity, or we can use l10n.createYourFirstField which we added. wait we didn't add the long text. I will just use l10n.createYourFirstField. wait, I'll add the long text later or just remove it.
                style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => context.go('/home'),
              icon: const Icon(Icons.add),
              label: Text(context.l10n.createYourFirstField),
            ),
          ],
        ),
      );
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<FieldModel>(
          value: _selectedField,
          hint: Text(context.l10n.chooseField,
              style: const TextStyle(color: Colors.white38)),
          dropdownColor: const Color(0xFF1a1a1a),
          isExpanded: true,
          items: fields
              .map((f) => DropdownMenuItem(
                    value: f,
                    child: Text(f.fieldName,
                        style: const TextStyle(color: Colors.white)),
                  ))
              .toList(),
          onChanged: (f) => f != null ? _onFieldSelected(f) : null,
        ),
      ),
    );
  }

  Widget _buildCropDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedCrop,
          hint: Text(context.l10n.selectCropType,
              style: const TextStyle(color: Colors.white38)),
          dropdownColor: const Color(0xFF1a1a1a),
          isExpanded: true,
          items: AppConstants.biomassRates.keys
              .map((c) => DropdownMenuItem(
                    value: c,
                    child: Text(c, style: const TextStyle(color: Colors.white)),
                  ))
              .toList(),
          onChanged: (c) => setState(() => _selectedCrop = c),
        ),
      ),
    );
  }

  Widget _buildTonnesInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _tonnesController,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            labelText: context.l10n.estimatedTonnes,
            prefixIcon: const Icon(Icons.scale_rounded, color: Colors.white54),
            suffixText: context.l10n.tonnes,
            suffixStyle: const TextStyle(color: Colors.white38),
          ),
        ),
        if (_selectedField != null)
          Padding(
            padding: const EdgeInsets.only(top: 6, left: 4),
            child: Text(
              context.l10n.estimatedTonnesDesc(
                '${AppConstants.residueFactors[_selectedCrop] ?? 2.5}',
                _selectedField!.areaAcres.toStringAsFixed(1)
              ),
              style: const TextStyle(color: Color(0xFF69F0AE), fontSize: 11),
            ),
          ),
      ],
    );
  }

  Widget _buildDistanceInfo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2E7D32).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border:
            Border.all(color: const Color(0xFF2E7D32).withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.local_shipping_rounded,
              color: Color(0xFF69F0AE), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.transportDistance,
                    style: const TextStyle(color: Colors.white54, fontSize: 12),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                Text(context.l10n.transportDistanceKm(_distanceKm.toStringAsFixed(1)),
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(error, style: const TextStyle(color: Colors.redAccent)),
    );
  }
}
