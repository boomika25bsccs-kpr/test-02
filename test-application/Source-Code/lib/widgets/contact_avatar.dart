import 'package:flutter/material.dart';

class ContactAvatar extends StatelessWidget {
  const ContactAvatar({
    super.key,
    required this.name,
    this.radius = 20,
  });

  final String name;
  final double radius;

  static const List<Color> _lightBgPalette = <Color>[
    Color(0xFFCCFBF1),
    Color(0xFFFEF3C7),
    Color(0xFFDBEAFE),
    Color(0xFFFCE7F3),
    Color(0xFFE0E7FF),
    Color(0xFFD1FAE5),
  ];

  static const List<Color> _lightFgPalette = <Color>[
    Color(0xFF0F766E),
    Color(0xFFB45309),
    Color(0xFF1D4ED8),
    Color(0xFFBE185D),
    Color(0xFF4338CA),
    Color(0xFF047857),
  ];

  static const List<Color> _darkBgPalette = <Color>[
    Color(0xFF134E4A),
    Color(0xFF451A03),
    Color(0xFF1E3A8A),
    Color(0xFF500724),
    Color(0xFF312E81),
    Color(0xFF064E3B),
  ];

  static const List<Color> _darkFgPalette = <Color>[
    Color(0xFF5EEAD4),
    Color(0xFFFBBF24),
    Color(0xFF93C5FD),
    Color(0xFFF9A8D4),
    Color(0xFFA5B4FC),
    Color(0xFF6EE7B7),
  ];

  String get _initials {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  int get _colorIndex {
    var hash = 0;
    for (final code in name.codeUnits) {
      hash = (hash * 31 + code) & 0x7FFFFFFF;
    }
    return hash % _lightBgPalette.length;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final index = _colorIndex;
    return CircleAvatar(
      radius: radius,
      backgroundColor: isDark ? _darkBgPalette[index] : _lightBgPalette[index],
      foregroundColor: isDark ? _darkFgPalette[index] : _lightFgPalette[index],
      child: Text(
        _initials,
        style: TextStyle(
          fontSize: radius * 0.72,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
