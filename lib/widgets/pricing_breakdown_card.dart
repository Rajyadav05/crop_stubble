import 'package:flutter/material.dart';
import '../models/pricing_estimation_model.dart';
import '../core/localization/localization_helper.dart';
import '../utils/currency_formatter.dart';
class PricingBreakdownCard extends StatelessWidget {
  final PricingEstimation estimation;
  final VoidCallback onSave;

  const PricingBreakdownCard({
    super.key,
    required this.estimation,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [const Color(0xFF1B5E20), const Color(0xFF0d0d0d)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFF00E676).withValues(alpha: 0.3)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                context.l10n.earningsEstimation,
                style: const TextStyle(
                  color: Color(0xFF00E676),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                CurrencyFormatter.format(estimation.farmerEarnings),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                context.l10n.netFarmerPayout,
                style: const TextStyle(color: Colors.white54, fontSize: 14),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF00E676).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '✅ ${context.l10n.weightTonnes(estimation.estimatedTonnes.toStringAsFixed(1))}',
                  style: const TextStyle(
                    color: Color(0xFF69F0AE),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 32),
              const Divider(color: Colors.white12),
              const SizedBox(height: 24),
              
              _buildRow(context.l10n.baseRate, '${CurrencyFormatter.format(estimation.biomassRate)} / t'),
              _buildRow(context.l10n.estimatedWeight, '${estimation.estimatedTonnes.toStringAsFixed(1)} tonnes', color: const Color(0xFF69F0AE)),
              _buildRow(context.l10n.grossValue, CurrencyFormatter.format(estimation.biomassRate * estimation.estimatedTonnes)),
              
              const SizedBox(height: 16),
              _buildRow(context.l10n.handlingCost, '- ${CurrencyFormatter.format(estimation.handlingCost)}', isNegative: true),
              
              const SizedBox(height: 24),
              const Divider(color: Colors.white12),
              const SizedBox(height: 24),
              
              Text(
                context.l10n.industryCostBreakdown,
                style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1),
              ),
              const SizedBox(height: 12),
              _buildRow(context.l10n.biomassPayout, CurrencyFormatter.format(estimation.farmerEarnings)),
              _buildRow(context.l10n.transport(estimation.distanceKm.toStringAsFixed(1)), CurrencyFormatter.format(estimation.transportCost)),
              _buildRow(context.l10n.platformFee, CurrencyFormatter.format(estimation.platformFee)),
              
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: _buildRow(
                  context.l10n.totalIndustryCost, 
                  CurrencyFormatter.format(estimation.industryTotalCost),
                  isBold: true,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 56,
          child: OutlinedButton.icon(
            onPressed: onSave,
            icon: const Icon(Icons.history_rounded),
            label: Text(context.l10n.saveToMyHistory),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF69F0AE),
              side: const BorderSide(color: Color(0xFF69F0AE)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRow(String label, String value, {bool isNegative = false, bool isBold = false, Color color = Colors.white70}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white54, fontSize: 14)),
          Text(
            value,
            style: TextStyle(
              color: isNegative ? Colors.redAccent : color,
              fontSize: 15,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
