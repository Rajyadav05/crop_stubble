/// Represents a farmer's profile row from the `farmers` table.
/// Authentication is handled by a custom bcrypt-based system.
class Farmer {
  final String id;
  final String fullName;
  final String username;
  final String email;
  final String? phoneNumber;
  final String? state;
  final String? district;
  final String? villageAddress;
  final List<String> preferredCrops;
  final double? totalLandArea;
  final String? profileImageUrl;
  final String role; // 'farmer' or 'admin'
  final DateTime createdAt;
  final DateTime? updatedAt;

  Farmer({
    required this.id,
    required this.fullName,
    required this.username,
    required this.email,
    this.phoneNumber,
    this.state,
    this.district,
    this.villageAddress,
    this.preferredCrops = const [],
    this.totalLandArea,
    this.profileImageUrl,
    this.role = 'farmer',
    required this.createdAt,
    this.updatedAt,
  });

  /// Profile completion percentage (0–100).
  int get completionPercentage {
    int filled = 0;
    const int total = 7;
    if (fullName.isNotEmpty) filled++;
    if (email.isNotEmpty) filled++;
    if (phoneNumber != null && phoneNumber!.isNotEmpty) filled++;
    if (state != null && state!.isNotEmpty) filled++;
    if (district != null && district!.isNotEmpty) filled++;
    if (villageAddress != null && villageAddress!.isNotEmpty) filled++;
    if (profileImageUrl != null && profileImageUrl!.isNotEmpty) filled++;
    return ((filled / total) * 100).round();
  }

  /// List of incomplete field names.
  List<String> get missingFields {
    final missing = <String>[];
    if (phoneNumber == null || phoneNumber!.isEmpty) missing.add('Phone Number');
    if (state == null || state!.isEmpty) missing.add('State');
    if (district == null || district!.isEmpty) missing.add('District');
    if (villageAddress == null || villageAddress!.isEmpty) missing.add('Village');
    if (profileImageUrl == null || profileImageUrl!.isEmpty) missing.add('Profile Photo');
    return missing;
  }

  /// True when the farmer has completed onboarding (state is the indicator).
  bool get isOnboarded => state != null && state!.isNotEmpty;

  bool get isProfileComplete => completionPercentage == 100;

  factory Farmer.fromJson(Map<String, dynamic> json) {
    return Farmer(
      id: json['id'] as String,
      fullName: json['full_name'] as String? ?? '',
      username: json['username'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phoneNumber: json['phone_number'] as String?,
      state: json['state'] as String?,
      district: json['district'] as String?,
      villageAddress: json['village_address'] as String?,
      preferredCrops: (json['preferred_crops'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      totalLandArea: (json['total_land_area'] as num?)?.toDouble(),
      profileImageUrl: json['profile_image_url'] as String?,
      role: json['role'] as String? ?? 'farmer',
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  /// Used when first creating the profile row (includes id, full_name, email).
  Map<String, dynamic> toInsertJson() {
    return {
      'id': id,
      'full_name': fullName,
      'username': username,
      'email': email,
      'phone_number': phoneNumber,
      'state': state,
      'district': district,
      'village_address': villageAddress,
      'preferred_crops': preferredCrops,
      'total_land_area': totalLandArea,
      'profile_image_url': profileImageUrl,
      'role': role,
    };
  }

  /// Used for UPDATE — only profile columns (not id/email/created_at).
  Map<String, dynamic> toUpdateJson() {
    return {
      'full_name': fullName,
      'phone_number': phoneNumber,
      'state': state,
      'district': district,
      'village_address': villageAddress,
      'preferred_crops': preferredCrops,
      'total_land_area': totalLandArea,
      'profile_image_url': profileImageUrl,
      'updated_at': DateTime.now().toIso8601String(),
    };
  }

  Farmer copyWith({
    String? id,
    String? fullName,
    String? username,
    String? email,
    String? phoneNumber,
    String? state,
    String? district,
    String? villageAddress,
    List<String>? preferredCrops,
    double? totalLandArea,
    String? profileImageUrl,
    String? role,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Farmer(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      username: username ?? this.username,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      state: state ?? this.state,
      district: district ?? this.district,
      villageAddress: villageAddress ?? this.villageAddress,
      preferredCrops: preferredCrops ?? this.preferredCrops,
      totalLandArea: totalLandArea ?? this.totalLandArea,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
