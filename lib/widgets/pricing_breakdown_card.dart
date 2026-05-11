import 'package:flutter/material.dart';
import '../models/pricing_estimation_model.dart';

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
              const Text(
                'EARNINGS ESTIMATION',
                style: TextStyle(
                  color: Color(0xFF00E676),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                '₹${estimation.farmerEarnings.toStringAsFixed(0)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const Text(
                'Net Farmer Payout',
                style: TextStyle(color: Colors.white54, fontSize: 14),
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
                  '✅ Weight: ${estimation.estimatedTonnes.toStringAsFixed(1)} tonnes',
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
              
              _buildRow('Base Rate', '₹${estimation.biomassRate.toStringAsFixed(0)} / t'),
              _buildRow('Estimated Weight', '${estimation.estimatedTonnes.toStringAsFixed(1)} tonnes', color: const Color(0xFF69F0AE)),
              _buildRow('Gross Value', '₹${(estimation.biomassRate * estimation.estimatedTonnes).toStringAsFixed(0)}'),
              
              const SizedBox(height: 16),
              _buildRow('Handling Cost', '- ₹${estimation.handlingCost.toStringAsFixed(0)}', isNegative: true),
              
              const SizedBox(height: 24),
              const Divider(color: Colors.white12),
              const SizedBox(height: 24),
              
              const Text(
                'INDUSTRY COST BREAKDOWN',
                style: TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1),
              ),
              const SizedBox(height: 12),
              _buildRow('Biomass Payout', '₹${estimation.farmerEarnings.toStringAsFixed(0)}'),
              _buildRow('Transport (${estimation.distanceKm.toStringAsFixed(1)}km)', '₹${estimation.transportCost.toStringAsFixed(0)}'),
              _buildRow('Platform Fee (3%)', '₹${estimation.platformFee.toStringAsFixed(0)}'),
              
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: _buildRow(
                  'Total Industry Cost', 
                  '₹${estimation.industryTotalCost.toStringAsFixed(0)}',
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
            label: const Text('Save to My History'),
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
