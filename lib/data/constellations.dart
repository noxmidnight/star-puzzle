/// Real constellation catalog — 10 levels each → 200 levels total.
class ConstellationDef {
  const ConstellationDef({
    required this.id,
    required this.name,
    required this.starOffsets,
  });

  final int id;
  final String name;

  /// Normalized star positions in [0,1]×[0,1] for procedural card art.
  final List<(double, double)> starOffsets;
}

const int kLevelsPerConstellation = 10;
const int kTotalLevels = 200;

const List<ConstellationDef> kConstellations = [
  ConstellationDef(id: 0, name: 'Orion', starOffsets: [
    (0.35, 0.15), (0.55, 0.18), (0.30, 0.40), (0.42, 0.42), (0.54, 0.44),
    (0.28, 0.70), (0.58, 0.72), (0.45, 0.55), (0.48, 0.30), (0.50, 0.85),
  ]),
  ConstellationDef(id: 1, name: 'Ursa Major', starOffsets: [
    (0.15, 0.55), (0.28, 0.48), (0.40, 0.45), (0.52, 0.48), (0.62, 0.40),
    (0.72, 0.28), (0.78, 0.42), (0.35, 0.60), (0.48, 0.65), (0.68, 0.55),
  ]),
  ConstellationDef(id: 2, name: 'Cassiopeia', starOffsets: [
    (0.15, 0.45), (0.32, 0.28), (0.50, 0.42), (0.68, 0.25), (0.85, 0.40),
    (0.25, 0.55), (0.40, 0.60), (0.60, 0.55), (0.75, 0.58), (0.50, 0.70),
  ]),
  ConstellationDef(id: 3, name: 'Lyra', starOffsets: [
    (0.50, 0.18), (0.38, 0.40), (0.62, 0.40), (0.35, 0.62), (0.65, 0.62),
    (0.50, 0.55), (0.45, 0.78), (0.55, 0.78), (0.28, 0.50), (0.72, 0.50),
  ]),
  ConstellationDef(id: 4, name: 'Cygnus', starOffsets: [
    (0.50, 0.12), (0.50, 0.32), (0.50, 0.52), (0.50, 0.72), (0.28, 0.40),
    (0.72, 0.40), (0.18, 0.48), (0.82, 0.48), (0.42, 0.88), (0.58, 0.88),
  ]),
  ConstellationDef(id: 5, name: 'Scorpius', starOffsets: [
    (0.20, 0.25), (0.32, 0.30), (0.42, 0.38), (0.50, 0.48), (0.55, 0.60),
    (0.58, 0.72), (0.48, 0.82), (0.35, 0.78), (0.65, 0.55), (0.72, 0.42),
  ]),
  ConstellationDef(id: 6, name: 'Leo', starOffsets: [
    (0.25, 0.35), (0.38, 0.28), (0.50, 0.32), (0.62, 0.38), (0.72, 0.45),
    (0.55, 0.55), (0.48, 0.68), (0.40, 0.78), (0.30, 0.55), (0.65, 0.65),
  ]),
  ConstellationDef(id: 7, name: 'Draco', starOffsets: [
    (0.70, 0.20), (0.62, 0.32), (0.55, 0.42), (0.48, 0.52), (0.42, 0.62),
    (0.50, 0.72), (0.62, 0.68), (0.35, 0.45), (0.28, 0.35), (0.22, 0.25),
  ]),
  ConstellationDef(id: 8, name: 'Andromeda', starOffsets: [
    (0.20, 0.70), (0.32, 0.58), (0.42, 0.48), (0.52, 0.38), (0.62, 0.28),
    (0.72, 0.22), (0.45, 0.62), (0.55, 0.55), (0.35, 0.40), (0.65, 0.45),
  ]),
  ConstellationDef(id: 9, name: 'Perseus', starOffsets: [
    (0.45, 0.20), (0.55, 0.32), (0.48, 0.45), (0.40, 0.58), (0.50, 0.68),
    (0.62, 0.55), (0.30, 0.40), (0.70, 0.40), (0.35, 0.75), (0.58, 0.78),
  ]),
  ConstellationDef(id: 10, name: 'Aquila', starOffsets: [
    (0.50, 0.25), (0.42, 0.40), (0.58, 0.40), (0.35, 0.55), (0.65, 0.55),
    (0.50, 0.60), (0.45, 0.78), (0.55, 0.78), (0.28, 0.45), (0.72, 0.45),
  ]),
  ConstellationDef(id: 11, name: 'Pegasus', starOffsets: [
    (0.30, 0.30), (0.55, 0.28), (0.58, 0.55), (0.32, 0.58), (0.70, 0.40),
    (0.22, 0.45), (0.45, 0.42), (0.48, 0.70), (0.65, 0.68), (0.40, 0.20),
  ]),
  ConstellationDef(id: 12, name: 'Taurus', starOffsets: [
    (0.25, 0.30), (0.40, 0.40), (0.55, 0.42), (0.70, 0.32), (0.48, 0.55),
    (0.42, 0.68), (0.58, 0.68), (0.35, 0.50), (0.62, 0.50), (0.50, 0.80),
  ]),
  ConstellationDef(id: 13, name: 'Gemini', starOffsets: [
    (0.35, 0.20), (0.55, 0.22), (0.32, 0.40), (0.58, 0.42), (0.30, 0.60),
    (0.60, 0.62), (0.28, 0.78), (0.62, 0.80), (0.42, 0.50), (0.50, 0.50),
  ]),
  ConstellationDef(id: 14, name: 'Hercules', starOffsets: [
    (0.40, 0.25), (0.55, 0.25), (0.38, 0.42), (0.57, 0.42), (0.35, 0.60),
    (0.60, 0.60), (0.45, 0.75), (0.55, 0.75), (0.48, 0.50), (0.50, 0.35),
  ]),
  ConstellationDef(id: 15, name: 'Virgo', starOffsets: [
    (0.50, 0.15), (0.45, 0.32), (0.55, 0.35), (0.40, 0.50), (0.60, 0.52),
    (0.48, 0.68), (0.58, 0.70), (0.35, 0.40), (0.65, 0.42), (0.52, 0.85),
  ]),
  ConstellationDef(id: 16, name: 'Bootes', starOffsets: [
    (0.50, 0.18), (0.42, 0.35), (0.58, 0.35), (0.35, 0.50), (0.65, 0.50),
    (0.40, 0.68), (0.60, 0.68), (0.50, 0.55), (0.30, 0.40), (0.70, 0.40),
  ]),
  ConstellationDef(id: 17, name: 'Corona Borealis', starOffsets: [
    (0.25, 0.45), (0.35, 0.32), (0.48, 0.28), (0.62, 0.32), (0.72, 0.45),
    (0.65, 0.58), (0.50, 0.62), (0.35, 0.58), (0.42, 0.48), (0.58, 0.48),
  ]),
  ConstellationDef(id: 18, name: 'Canis Major', starOffsets: [
    (0.35, 0.25), (0.48, 0.35), (0.55, 0.48), (0.45, 0.58), (0.35, 0.70),
    (0.60, 0.40), (0.70, 0.55), (0.28, 0.45), (0.52, 0.72), (0.62, 0.68),
  ]),
  ConstellationDef(id: 19, name: 'Hydra', starOffsets: [
    (0.15, 0.40), (0.25, 0.35), (0.35, 0.42), (0.45, 0.48), (0.55, 0.45),
    (0.65, 0.50), (0.75, 0.55), (0.82, 0.65), (0.40, 0.60), (0.60, 0.68),
  ]),
];

ConstellationDef constellationForLevel(int level) {
  final index = ((level - 1) ~/ kLevelsPerConstellation)
      .clamp(0, kConstellations.length - 1);
  return kConstellations[index];
}

int levelInConstellation(int level) => ((level - 1) % kLevelsPerConstellation) + 1;

int firstLevelOfConstellation(int constellationId) =>
    constellationId * kLevelsPerConstellation + 1;
