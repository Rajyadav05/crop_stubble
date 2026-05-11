import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../models/farmer_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/farmer_profile_provider.dart';
import '../../utils/india_states.dart';
import '../../widgets/crop_chips.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Form fields
  final _phoneController = TextEditingController();
  final _districtController = TextEditingController();
  final _villageController = TextEditingController();
  final _landAreaController = TextEditingController();

  String? _selectedState;
  List<String> _selectedCrops = [];
  File? _pickedImage;
  bool _isLoading = false;

  final _totalPages = 4;

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  void _prevPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 800,
    );
    if (picked != null) {
      setState(() => _pickedImage = File(picked.path));
    }
  }

  Future<void> _saveProfile() async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;

    setState(() => _isLoading = true);
    try {
      String? imageUrl;

      // Upload image if picked
      if (_pickedImage != null) {
        imageUrl = await ref
            .read(farmerProfileProvider.notifier)
            .uploadImage(user['id'] as String, _pickedImage!);
      }

      final farmer = Farmer(
        id: user['id'] as String,
        fullName: user['full_name'] as String? ?? '',
        username: user['username'] as String? ?? '',
        email: user['email'] as String? ?? '',
        phoneNumber: _phoneController.text.trim().isEmpty
            ? null
            : _phoneController.text.trim(),
        state: _selectedState,
        district: _districtController.text.trim().isEmpty
            ? null
            : _districtController.text.trim(),
        villageAddress: _villageController.text.trim().isEmpty
            ? null
            : _villageController.text.trim(),
        preferredCrops: _selectedCrops,
        totalLandArea: double.tryParse(_landAreaController.text.trim()),
        profileImageUrl: imageUrl,
        createdAt: DateTime.now(),
      );

      final success = await ref
          .read(farmerProfileProvider.notifier)
          .updateProfile(farmer);

      if (success && mounted) {
        context.go('/dashboard');
      } else if (mounted) {
        _showSnack('Failed to save profile. Please try again.');
      }
    } catch (e) {
      _showSnack('Error: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showSnack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final name = user?['full_name'] as String? ?? 'Farmer';

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                children: [
                  Row(
                    children: [
                      if (_currentPage > 0)
                        IconButton(
                          onPressed: _prevPage,
                          icon: const Icon(Icons.arrow_back_ios_new_rounded,
                              color: Colors.white70, size: 20),
                        ),
                      Expanded(
                        child: Text(
                          'Step ${_currentPage + 1} of $_totalPages',
                          style: const TextStyle(
                              color: Colors.white54, fontSize: 13),
                          textAlign: _currentPage > 0
                              ? TextAlign.center
                              : TextAlign.left,
                        ),
                      ),
                      if (_currentPage > 0) const SizedBox(width: 40),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Progress bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: (_currentPage + 1) / _totalPages,
                      backgroundColor: Colors.white12,
                      valueColor: const AlwaysStoppedAnimation(
                          Color(0xFF00E676)),
                      minHeight: 4,
                    ),
                  ),
                ],
              ),
            ),

            // Pages
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (i) => setState(() => _currentPage = i),
                children: [
                  _Page1Personal(name: name),
                  _Page2Location(
                    selectedState: _selectedState,
                    districtController: _districtController,
                    villageController: _villageController,
                    onStateChanged: (s) =>
                        setState(() => _selectedState = s),
                  ),
                  _Page3FarmInfo(
                    selectedCrops: _selectedCrops,
                    landAreaController: _landAreaController,
                    onCropsChanged: (c) =>
                        setState(() => _selectedCrops = c),
                  ),
                  _Page4Photo(
                    pickedImage: _pickedImage,
                    name: name,
                    onPickImage: _pickImage,
                  ),
                ],
              ),
            ),

            // Bottom button
            Padding(
              padding: const EdgeInsets.all(20),
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                          color: Color(0xFF00E676)))
                  : SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _currentPage < _totalPages - 1
                            ? _nextPage
                            : _saveProfile,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2E7D32),
                          foregroundColor: Colors.white,
                          padding:
                              const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          _currentPage < _totalPages - 1
                              ? 'Continue'
                              : 'Save Profile & Go to Dashboard',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _phoneController.dispose();
    _districtController.dispose();
    _villageController.dispose();
    _landAreaController.dispose();
    super.dispose();
  }
}

// ── Page 1: Personal Info ────────────────────────────────────────────────────

class _Page1Personal extends StatelessWidget {
  final String name;

  const _Page1Personal({required this.name});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          const Text('👋 Welcome!',
              style: TextStyle(color: Colors.white54, fontSize: 16)),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            "Let's set up your farmer profile.\nThis helps buyers find your biomass.",
            style: TextStyle(color: Colors.white60, fontSize: 15),
          ),
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1a2a1a),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                  color: const Color(0xFF00E676).withValues(alpha: 0.2)),
            ),
            child: Column(
              children: const [
                _InfoRow(
                    icon: Icons.location_on_rounded,
                    text: 'Your location details'),
                SizedBox(height: 16),
                _InfoRow(
                    icon: Icons.grass_rounded,
                    text: 'Crops you grow'),
                SizedBox(height: 16),
                _InfoRow(
                    icon: Icons.photo_camera_rounded,
                    text: 'Profile photo (optional)'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF00E676), size: 22),
        const SizedBox(width: 14),
        Text(text,
            style: const TextStyle(color: Colors.white70, fontSize: 14)),
      ],
    );
  }
}

// ── Page 2: Location ─────────────────────────────────────────────────────────

class _Page2Location extends StatelessWidget {
  final String? selectedState;
  final TextEditingController districtController;
  final TextEditingController villageController;
  final ValueChanged<String?> onStateChanged;

  const _Page2Location({
    required this.selectedState,
    required this.districtController,
    required this.villageController,
    required this.onStateChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          const Text('📍 Your Location',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('Help buyers know where your fields are.',
              style: TextStyle(color: Colors.white54, fontSize: 14)),
          const SizedBox(height: 32),

          // State dropdown
          const Text('State',
              style: TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF1a1a1a),
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedState,
                isExpanded: true,
                dropdownColor: const Color(0xFF1a2a1a),
                hint: const Text('Select State',
                    style: TextStyle(color: Colors.white38)),
                style: const TextStyle(color: Colors.white, fontSize: 15),
                items: IndiaStates.list
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: onStateChanged,
              ),
            ),
          ),
          const SizedBox(height: 20),

          _FormField(controller: districtController, label: 'District'),
          const SizedBox(height: 20),
          _FormField(
              controller: villageController,
              label: 'Village / Address',
              hint: 'e.g. Koregaon, Satara'),
        ],
      ),
    );
  }
}

// ── Page 3: Farm Info ────────────────────────────────────────────────────────

class _Page3FarmInfo extends StatelessWidget {
  final List<String> selectedCrops;
  final TextEditingController landAreaController;
  final ValueChanged<List<String>> onCropsChanged;

  const _Page3FarmInfo({
    required this.selectedCrops,
    required this.landAreaController,
    required this.onCropsChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          const Text('🌾 Your Farm',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('Tell us about what you grow.',
              style: TextStyle(color: Colors.white54, fontSize: 14)),
          const SizedBox(height: 32),
          const Text('Preferred Crops (select all that apply)',
              style: TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.w500)),
          const SizedBox(height: 12),
          CropChips(
            selected: selectedCrops,
            onChanged: onCropsChanged,
          ),
          const SizedBox(height: 28),
          _FormField(
            controller: landAreaController,
            label: 'Total Land Area (acres)',
            hint: 'e.g. 5.5',
            keyboardType: TextInputType.number,
          ),
        ],
      ),
    );
  }
}

// ── Page 4: Photo ────────────────────────────────────────────────────────────

class _Page4Photo extends StatelessWidget {
  final File? pickedImage;
  final String name;
  final VoidCallback onPickImage;

  const _Page4Photo({
    required this.pickedImage,
    required this.name,
    required this.onPickImage,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 8),
          const Text('📸 Profile Photo',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('Optional — you can skip this step.',
              style: TextStyle(color: Colors.white54, fontSize: 14)),
          const SizedBox(height: 40),
          GestureDetector(
            onTap: onPickImage,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircleAvatar(
                  radius: 72,
                  backgroundColor: const Color(0xFF1B5E20),
                  backgroundImage: pickedImage != null
                      ? FileImage(pickedImage!)
                      : null,
                  child: pickedImage == null
                      ? Text(
                          name.isNotEmpty ? name[0].toUpperCase() : '?',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 48,
                              fontWeight: FontWeight.bold),
                        )
                      : null,
                ),
                Positioned(
                  bottom: 4,
                  right: 4,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF00E676),
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: const Color(0xFF0d0d0d), width: 3),
                    ),
                    child: const Icon(Icons.camera_alt_rounded,
                        color: Colors.black, size: 18),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          TextButton.icon(
            onPressed: onPickImage,
            icon: const Icon(Icons.photo_library_rounded,
                color: Color(0xFF69F0AE)),
            label: Text(
              pickedImage == null
                  ? 'Choose from Gallery'
                  : 'Change Photo',
              style: const TextStyle(color: Color(0xFF69F0AE)),
            ),
          ),
          if (pickedImage != null) ...[
            const SizedBox(height: 8),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle_rounded,
                    color: Color(0xFF00E676), size: 16),
                SizedBox(width: 6),
                Text('Photo selected',
                    style: TextStyle(
                        color: Color(0xFF00E676), fontSize: 13)),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

// ── Shared form field ─────────────────────────────────────────────────────────

class _FormField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final TextInputType keyboardType;

  const _FormField({
    required this.controller,
    required this.label,
    this.hint,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                color: Colors.white70,
                fontSize: 13,
                fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.white24),
            filled: true,
            fillColor: const Color(0xFF1a1a1a),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                  color: Color(0xFF00E676), width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 14),
          ),
        ),
      ],
    );
  }
}
