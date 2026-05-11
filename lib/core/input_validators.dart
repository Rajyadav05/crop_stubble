/// Reusable input validators for forms to ensure data integrity and security.
class InputValidators {
  static String? required(String? value, [String message = 'This field is required']) {
    if (value == null || value.trim().isEmpty) return message;
    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) return 'Phone number is required';
    final regex = RegExp(r'^\+?[0-9]{10,14}$');
    if (!regex.hasMatch(value.trim())) return 'Enter a valid phone number';
    return null;
  }

  static String? number(String? value) {
    if (value == null || value.trim().isEmpty) return 'This field is required';
    if (double.tryParse(value.trim()) == null) return 'Enter a valid number';
    return null;
  }

  static String? minLength(String? value, int min, [String? message]) {
    if (value == null || value.trim().isEmpty) return 'This field is required';
    if (value.trim().length < min) return message ?? 'Minimum $min characters required';
    return null;
  }

  /// Sanitizes text input to prevent basic injection issues
  /// (Though Supabase parameterized queries handle SQL injection securely)
  static String sanitize(String input) {
    return input.trim().replaceAll(RegExp(r'[<>]'), '');
  }
}
