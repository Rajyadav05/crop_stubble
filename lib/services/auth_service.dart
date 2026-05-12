import 'package:bcrypt/bcrypt.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Custom Auth Service usingbcrypt for password hashing and the 'farmers' table.
class AuthService {
  final SupabaseClient _supabase;

  AuthService(this._supabase);

  /// Register a new farmer.
  /// 1. Check if username exists.
  /// 2. Hash password using bcrypt.
  /// 3. Insert into 'farmers' table.
  Future<Map<String, dynamic>> register({
    required String fullName,
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      // 1. Check for existing username
      final existing = await _supabase
          .from('farmers')
          .select('id')
          .eq('username', username)
          .maybeSingle();

      if (existing != null) {
        throw Exception('Username already taken.');
      }

      // 2. Hash password
      final String hashed = BCrypt.hashpw(password, BCrypt.gensalt());

      // 3. Insert
      final data = await _supabase
          .from('farmers')
          .insert({
            'full_name': fullName,
            'username': username,
            'email': email,
            'password_hash': hashed,
          })
          .select()
          .single();

      return data;
    } catch (e) {
      rethrow;
    }
  }

  /// Login a farmer.
  /// 1. Fetch user by username or email.
  /// 2. Verify bcrypt hash.
  Future<Map<String, dynamic>> login({
    required String usernameOrEmail,
    required String password,
  }) async {
    try {
      print('[AUTH_SERVICE] Attempting login for: $usernameOrEmail');

      // 1. Fetch user (check username OR email)
      final data = await _supabase
          .from('farmers')
          .select()
          .or('username.eq.$usernameOrEmail,email.eq.$usernameOrEmail')
          .maybeSingle();

      if (data == null) {
        print('[AUTH_SERVICE] ERROR: User not found in farmers table');
        throw Exception('User not found.');
      }

      print(
          '[AUTH_SERVICE] User found: ID=${data['id']}, Username=${data['username']}');

      // 2. Verify hash
      final String hashed = data['password_hash'];
      if (!BCrypt.checkpw(password, hashed)) {
        print('[AUTH_SERVICE] ERROR: Password verification failed');
        throw Exception('Invalid password.');
      }

      print('[AUTH_SERVICE] Login successful - Farmer ID: ${data['id']}');
      return data;
    } catch (e) {
      print('[AUTH_SERVICE] Login error: $e');
      rethrow;
    }
  }
}
