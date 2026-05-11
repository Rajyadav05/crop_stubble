import 'package:flutter/material.dart';

/// Multi-select crop chip group for preferred crops selection.
class CropChips extends StatefulWidget {
  final List<String> selected;
  final ValueChanged<List<String>> onChanged;

  const CropChips({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  State<CropChips> createState() => _CropChipsState();
}

class _CropChipsState extends State<CropChips> {
  static const List<String> _allCrops = [
    'Rice',
    'Wheat',
    'Sugarcane',
    'Cotton',
    'Maize',
    'Soybean',
    'Pulses',
    'Groundnut',
    'Sunflower',
    'Millets',
    'Barley',
    'Mustard',
    'Other',
  ];

  late List<String> _selected;

  @override
  void initState() {
    super.initState();
    _selected = List.from(widget.selected);
  }

  void _toggle(String crop) {
    setState(() {
      if (_selected.contains(crop)) {
        _selected.remove(crop);
      } else {
        _selected.add(crop);
      }
    });
    widget.onChanged(List.from(_selected));
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _allCrops.map((crop) {
        final isSelected = _selected.contains(crop);
        return GestureDetector(
          onTap: () => _toggle(crop),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFF2E7D32)
                  : const Color(0xFF1a2a1a),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF00E676)
                    : Colors.white24,
                width: 1.2,
              ),
            ),
            child: Text(
              crop,
              style: TextStyle(
                color:
                    isSelected ? const Color(0xFF00E676) : Colors.white60,
                fontSize: 13,
                fontWeight:
                    isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
