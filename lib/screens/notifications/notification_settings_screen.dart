import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../models/notification_settings_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  late NotificationSettingsModel _settings;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('notification_settings');
    if (raw != null) {
      _settings = NotificationSettingsModel.fromJson(jsonDecode(raw));
    } else {
      _settings = NotificationSettingsModel();
    }
    setState(() => _isLoading = false);
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('notification_settings', jsonEncode(_settings.toJson()));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Settings saved')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: const Text('Notification Settings'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFF00E676)))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Choose which notifications you want to receive.',
                    style: TextStyle(color: Colors.white54, fontSize: 14),
                  ),
                  const SizedBox(height: 24),

                  _buildCategory(
                    'Listing Alerts',
                    'Approval and rejection updates for your listings.',
                    Icons.inventory_2_rounded,
                    const Color(0xFFFF6E40),
                    _settings.listingAlerts,
                    (v) => setState(() => _settings = _settings.copyWith(listingAlerts: v)),
                  ),
                  _buildCategory(
                    'Order Alerts',
                    'New orders, acceptances, and rejections.',
                    Icons.receipt_long_rounded,
                    const Color(0xFFE040FB),
                    _settings.orderAlerts,
                    (v) => setState(() => _settings = _settings.copyWith(orderAlerts: v)),
                  ),
                  _buildCategory(
                    'Logistics Alerts',
                    'Pickup assignments, transit, and delivery updates.',
                    Icons.local_shipping_rounded,
                    const Color(0xFF40C4FF),
                    _settings.logisticsAlerts,
                    (v) => setState(() => _settings = _settings.copyWith(logisticsAlerts: v)),
                  ),
                  _buildCategory(
                    'Payment Alerts',
                    'Settlement processing and payment completions.',
                    Icons.account_balance_wallet_rounded,
                    const Color(0xFF69F0AE),
                    _settings.paymentAlerts,
                    (v) => setState(() => _settings = _settings.copyWith(paymentAlerts: v)),
                  ),
                  _buildCategory(
                    'System Alerts',
                    'Platform announcements and maintenance notices.',
                    Icons.info_outline,
                    Colors.orangeAccent,
                    _settings.systemAlerts,
                    (v) => setState(() => _settings = _settings.copyWith(systemAlerts: v)),
                  ),

                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: _saveSettings,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00E676),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Save Preferences', style: TextStyle(color: Colors.black87, fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildCategory(String title, String subtitle, IconData icon, Color color, bool value, ValueChanged<bool> onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                const SizedBox(height: 2),
                Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 12)),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF00E676),
          ),
        ],
      ),
    );
  }
}
