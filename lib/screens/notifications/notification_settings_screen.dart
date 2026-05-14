import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../models/notification_settings_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../core/localization/localization_helper.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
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
    await prefs.setString(
        'notification_settings', jsonEncode(_settings.toJson()));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.settingsSaved)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: Text(context.l10n.notificationSettingsTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF00E676)))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.chooseWhichNotificationsYouWantToReceive,
                    style: const TextStyle(color: Colors.white54, fontSize: 14),
                  ),
                  const SizedBox(height: 24),
                  _buildCategory(
                    context.l10n.listingAlerts,
                    context.l10n.listingAlertsDescription,
                    Icons.inventory_2_rounded,
                    const Color(0xFFFF6E40),
                    _settings.listingAlerts,
                    (v) => setState(
                        () => _settings = _settings.copyWith(listingAlerts: v)),
                  ),
                  _buildCategory(
                    context.l10n.orderAlerts,
                    context.l10n.orderAlertsDescription,
                    Icons.receipt_long_rounded,
                    const Color(0xFFE040FB),
                    _settings.orderAlerts,
                    (v) => setState(
                        () => _settings = _settings.copyWith(orderAlerts: v)),
                  ),
                  _buildCategory(
                    context.l10n.logisticsAlerts,
                    context.l10n.logisticsAlertsDescription,
                    Icons.local_shipping_rounded,
                    const Color(0xFF40C4FF),
                    _settings.logisticsAlerts,
                    (v) => setState(() =>
                        _settings = _settings.copyWith(logisticsAlerts: v)),
                  ),
                  _buildCategory(
                    context.l10n.paymentAlerts,
                    context.l10n.paymentAlertsDescription,
                    Icons.account_balance_wallet_rounded,
                    const Color(0xFF69F0AE),
                    _settings.paymentAlerts,
                    (v) => setState(
                        () => _settings = _settings.copyWith(paymentAlerts: v)),
                  ),
                  _buildCategory(
                    context.l10n.systemAlerts,
                    context.l10n.systemAlertsDescription,
                    Icons.info_outline,
                    Colors.orangeAccent,
                    _settings.systemAlerts,
                    (v) => setState(
                        () => _settings = _settings.copyWith(systemAlerts: v)),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: _saveSettings,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00E676),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text(context.l10n.savePreferences,
                        style: const TextStyle(
                            color: Colors.black87,
                            fontSize: 16,
                            fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildCategory(String title, String subtitle, IconData icon,
      Color color, bool value, ValueChanged<bool> onChanged) {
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
                Text(title,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 2),
                Text(subtitle,
                    style:
                        const TextStyle(color: Colors.white54, fontSize: 12)),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: const Color(0xFF00E676),
          ),
        ],
      ),
    );
  }
}
