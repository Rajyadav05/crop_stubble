import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../providers/auth_provider.dart';
import '../../providers/farmer_profile_provider.dart';
import '../../utils/india_states.dart';
import '../../widgets/crop_chips.dart';
import '../../widgets/profile_avatar.dart';
import '../../core/localization/localization_helper.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _districtController = TextEditingController();
  final _villageController = TextEditingController();
  final _landAreaController = TextEditingController();

  String? _selectedState;
  List<String> _selectedCrops = [];
  File? _pickedImage;
  bool _isLoading = false;
  bool _isImageUploading = false;

  @override
  void initState() {
    super.initState();
    // Pre-fill from current profile
    final farmer = ref.read(farmerProfileProvider).valueOrNull;
    if (farmer != null) {
      _nameController.text = farmer.fullName;
      _phoneController.text = farmer.phoneNumber ?? '';
      _selectedState = farmer.state;
      _districtController.text = farmer.district ?? '';
      _villageController.text = farmer.villageAddress ?? '';
      _landAreaController.text =
          farmer.totalLandArea?.toString() ?? '';
      _selectedCrops = List.from(farmer.preferredCrops);
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
        source: ImageSource.gallery, imageQuality: 85, maxWidth: 800);
    if (picked != null) setState(() => _pickedImage = File(picked.path));
  }

  Future<void> _save() async {
    final user = ref.read(currentUserProvider);
    final currentFarmer = ref.read(farmerProfileProvider).valueOrNull;
    if (user == null || currentFarmer == null) return;

    setState(() => _isLoading = true);
    try {
      String? imageUrl = currentFarmer.profileImageUrl;

      // Upload new image if picked
      if (_pickedImage != null) {
        setState(() => _isImageUploading = true);
        imageUrl = await ref
            .read(farmerProfileProvider.notifier)
            .uploadImage(user['id'] as String, _pickedImage!);
        setState(() => _isImageUploading = false);
      }

      final updated = currentFarmer.copyWith(
        fullName: _nameController.text.trim().isEmpty
            ? currentFarmer.fullName
            : _nameController.text.trim(),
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
        totalLandArea:
            double.tryParse(_landAreaController.text.trim()),
        profileImageUrl: imageUrl,
      );

      final success = await ref
          .read(farmerProfileProvider.notifier)
          .updateProfile(updated);

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.profileUpdated),
              backgroundColor: Color(0xFF2E7D32)),
        );
        context.pop();
      } else if (mounted) {
        _showSnack(context.l10n.failedToUpdateProfile);
      }
    } catch (e) {
      _showSnack(context.l10n.error(e.toString()));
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
    final l10n = context.l10n;
    final farmer = ref.watch(farmerProfileProvider).valueOrNull;

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        title: Text(l10n.editProfileButton),
        centerTitle: true,
        actions: [
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(14),
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                    color: Colors.white, strokeWidth: 2),
              ),
            )
          else
            IconButton(
              icon: const Icon(Icons.check_rounded),
              onPressed: _save,
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar
            Center(
              child: ProfileAvatar(
                name: farmer?.fullName ?? '',
                imageUrl: _pickedImage != null
                    ? null
                    : farmer?.profileImageUrl,
                radius: 52,
                showEditBadge: true,
                onTap: _pickImage,
              ),
            ),
            if (_pickedImage != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Center(
                  child: Text(l10n.newPhotoSelected,
                      style: const TextStyle(
                          color: Color(0xFF00E676), fontSize: 12)),
                ),
              ),
            if (_isImageUploading)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Center(
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                        color: Color(0xFF00E676), strokeWidth: 2),
                  ),
                ),
              ),
            const SizedBox(height: 28),

            // Personal
            _SectionHeader(l10n.personalInfo),
            const SizedBox(height: 12),
            _Field(controller: _nameController, label: l10n.fullName,
                icon: Icons.person_outline_rounded),
            const SizedBox(height: 14),
            _Field(controller: _phoneController, label: l10n.phoneNumber,
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone),
            const SizedBox(height: 28),

            // Location
            _SectionHeader(l10n.location),
            const SizedBox(height: 12),
            Text(l10n.state,
                style: TextStyle(color: Colors.white70, fontSize: 13)),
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
                  value: _selectedState,
                  isExpanded: true,
                  dropdownColor: const Color(0xFF1a2a1a),
                  hint: Text(l10n.selectState,
                      style: TextStyle(color: Colors.white38)),
                  style: const TextStyle(color: Colors.white, fontSize: 15),
                  items: IndiaStates.list
                      .map((s) =>
                          DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (s) => setState(() => _selectedState = s),
                ),
              ),
            ),
            const SizedBox(height: 14),
            _Field(controller: _districtController, label: l10n.district,
                icon: Icons.location_city_rounded),
            const SizedBox(height: 14),
            _Field(controller: _villageController, label: l10n.villageOrAddress,
                icon: Icons.home_rounded),
            const SizedBox(height: 28),

            // Farm
            _SectionHeader(l10n.farmDetails),
            const SizedBox(height: 12),
            _Field(controller: _landAreaController,
                label: l10n.totalLandAreaAcres,
                icon: Icons.landscape_rounded,
                keyboardType: TextInputType.number),
            const SizedBox(height: 16),
            Text(l10n.preferredCrops,
                style: TextStyle(color: Colors.white70, fontSize: 13)),
            const SizedBox(height: 10),
            CropChips(
              selected: _selectedCrops,
              onChanged: (c) => setState(() => _selectedCrops = c),
            ),
            const SizedBox(height: 32),

            // Save button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2))
                    : Text(l10n.saveChanges,
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _districtController.dispose();
    _villageController.dispose();
    _landAreaController.dispose();
    super.dispose();
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(title,
        style: const TextStyle(
            color: Color(0xFF00E676),
            fontSize: 13,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5));
  }
}

class _Field extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final TextInputType keyboardType;

  const _Field({
    required this.controller,
    required this.label,
    required this.icon,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white54),
        prefixIcon: Icon(icon, color: Colors.white38, size: 20),
        filled: true,
        fillColor: const Color(0xFF1a1a1a),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide:
                const BorderSide(color: Color(0xFF00E676), width: 1.5)),
      ),
    );
  }
}
