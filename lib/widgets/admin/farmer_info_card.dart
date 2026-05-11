import 'package:flutter/material.dart';
import '../../models/farmer_model.dart';

class FarmerInfoCard extends StatelessWidget {
  final Farmer farmer;

  const FarmerInfoCard({super.key, required this.farmer});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF141414),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.person_rounded, color: Color(0xFF00E676), size: 20),
              SizedBox(width: 8),
              Text('Farmer Details',
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15)),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: const Color(0xFF1e1e1e),
                backgroundImage: farmer.profileImageUrl != null
                    ? NetworkImage(farmer.profileImageUrl!)
                    : null,
                child: farmer.profileImageUrl == null
                    ? Text(
                        farmer.fullName.isNotEmpty
                            ? farmer.fullName[0].toUpperCase()
                            : '?',
                        style: const TextStyle(
                            color: Color(0xFF00E676),
                            fontSize: 22,
                            fontWeight: FontWeight.bold),
                      )
                    : null,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(farmer.fullName,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 2),
                    Text('@${farmer.username}',
                        style: const TextStyle(
                            color: Colors.white38, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(color: Colors.white10),
          const SizedBox(height: 10),
          _infoRow(Icons.email_rounded, farmer.email),
          if (farmer.phoneNumber != null)
            _infoRow(Icons.phone_rounded, farmer.phoneNumber!),
          if (farmer.villageAddress != null)
            _infoRow(Icons.location_on_rounded,
                [farmer.villageAddress, farmer.district, farmer.state]
                    .where((e) => e != null && e.isNotEmpty)
                    .join(', ')),
          if (farmer.totalLandArea != null)
            _infoRow(Icons.map_rounded,
                '${farmer.totalLandArea!.toStringAsFixed(2)} acres total'),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 14, color: Colors.white38),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text,
                style:
                    const TextStyle(color: Colors.white70, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}
