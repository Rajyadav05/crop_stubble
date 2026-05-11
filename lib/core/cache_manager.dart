import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'env_config.dart';
import 'app_logger.dart';

/// Simple local caching utility based on SharedPreferences.
/// For heavy data (like offline maps or large datasets), Hive would be better,
/// but SharedPreferences is sufficient for MVP API caching.
class CacheManager {
  static final CacheManager _instance = CacheManager._internal();
  static CacheManager get instance => _instance;

  CacheManager._internal();

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> set(String key, dynamic value, {Duration? ttl}) async {
    if (_prefs == null) await init();
    try {
      final expiry = DateTime.now().add(ttl ?? EnvConfig.instance.cacheExpiry);
      final data = {
        'v': value,
        'e': expiry.toIso8601String(),
      };
      await _prefs!.setString('cache_$key', jsonEncode(data));
    } catch (e) {
      AppLogger.e('Cache write error: $key', e);
    }
  }

  Future<dynamic> get(String key) async {
    if (_prefs == null) await init();
    try {
      final raw = _prefs!.getString('cache_$key');
      if (raw == null) return null;

      final data = jsonDecode(raw);
      final expiry = DateTime.parse(data['e']);
      
      if (DateTime.now().isAfter(expiry)) {
        await remove(key);
        return null; // Expired
      }
      return data['v'];
    } catch (e) {
      AppLogger.e('Cache read error: $key', e);
      return null;
    }
  }

  Future<void> remove(String key) async {
    if (_prefs == null) await init();
    await _prefs!.remove('cache_$key');
  }

  Future<void> clearAll() async {
    if (_prefs == null) await init();
    final keys = _prefs!.getKeys().where((k) => k.startsWith('cache_'));
    for (final k in keys) {
      await _prefs!.remove(k);
    }
  }
}
