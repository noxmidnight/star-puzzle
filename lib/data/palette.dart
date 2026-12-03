import 'package:material_ui/material_ui.dart';

/// Orb color identity with a distinct shape for colorblind support.
enum OrbShape {
  circle,
  diamond,
  triangle,
  square,
  star,
  hexagon,
  cross,
  crescent,
  pentagon,
  heart,
}

class OrbColor {
  const OrbColor({
    required this.id,
    required this.name,
    required this.color,
    required this.shape,
  });

  final int id;
  final String name;
  final Color color;
  final OrbShape shape;
}

/// Up to 10 distinct colors used by the level generator.
const List<OrbColor> kOrbPalette = [
  OrbColor(id: 0, name: 'Ruby', color: Color(0xFFFF5A6A), shape: OrbShape.circle),
  OrbColor(id: 1, name: 'Azure', color: Color(0xFF4DB6FF), shape: OrbShape.diamond),
  OrbColor(id: 2, name: 'Lime', color: Color(0xFF7CFF8A), shape: OrbShape.triangle),
  OrbColor(id: 3, name: 'Amber', color: Color(0xFFFFC857), shape: OrbShape.square),
  OrbColor(id: 4, name: 'Violet', color: Color(0xFFC084FC), shape: OrbShape.star),
  OrbColor(id: 5, name: 'Cyan', color: Color(0xFF2EE6D6), shape: OrbShape.hexagon),
  OrbColor(id: 6, name: 'Coral', color: Color(0xFFFF8A5B), shape: OrbShape.cross),
  OrbColor(id: 7, name: 'Rose', color: Color(0xFFFF6BA8), shape: OrbShape.crescent),
  OrbColor(id: 8, name: 'Sky', color: Color(0xFF7EB6FF), shape: OrbShape.pentagon),
  OrbColor(id: 9, name: 'Mint', color: Color(0xFF5DFFC2), shape: OrbShape.heart),
];

OrbColor orbById(int id) => kOrbPalette[id % kOrbPalette.length];
