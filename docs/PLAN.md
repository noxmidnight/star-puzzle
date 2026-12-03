# Star Puzzle: Constellations — Implementation Plan

**Package:** `com.noxmidnight.starpuzzle`  
**Version:** `0.1.0+1`  
**Platform:** Android first, portrait only  
**Stack:** Flutter (stable) + Dart, plain widgets + CustomPainter, `shared_preferences`, `audioplayers`

## Game design

Color-sort puzzle: tubes hold up to **4** colored star-orbs. Tap a tube to pick the contiguous top run of the same color; tap another to pour if the destination is empty or its top color matches and capacity allows. Win when every tube is empty or a **full** solid color (capacity 4).

**Fair-ads differentiator (no real ads in v0.1):** unlimited Undo, free Restart, Music/SFX/Vibration toggles, no mid-play forced ads. `AdService` stub only (rewarded hint / remove-ads) for later AdMob.

**Progression:** Each cleared level lights one star on the current constellation card (10 levels/card). Completing a card unlocks the next constellation in the gallery.

**Accessibility:** Every color has a distinct orb shape/symbol for colorblind support.

## Screens

1. **Title** — Animated starfield (`CustomPainter` + ticker), brand title, pulsing “Tap to start”, gear → Settings.
2. **Settings** — Music / SFX / Vibration toggles; Reset progress (confirm); Privacy policy placeholder URL; version string. Persisted via `shared_preferences`.
3. **Level select / map** — Constellation progress card on top; numbered level chips (locked / unlocked / completed+star).
4. **Game** — Tubes, move counter, Undo (unlimited), Restart, Back, level #; win overlay lights constellation star + Next.
5. **Constellation gallery** — Grid of cards: filled, partially lit, or locked silhouette.

## Level generation

- **Deterministic** per level number: `Random(levelSeed(level))`.
- **Solvable by construction:** start from a solved layout, apply N reverse-legal pours (scramble). Optional BFS verifier in tests for levels 1–200.
- **Curve:** level 1 → ~3 colors / 5 tubes; grow toward ~10 colors / 12 tubes by higher levels. Capacity always 4. Empty tubes = `tubes - colors` (typically 2 empties).
- **≥200 levels**; **10 levels per constellation**.
- Constellation names (real): Orion, Ursa Major, Cassiopeia, Lyra, Cygnus, Scorpius, Leo, Draco, Andromeda, Perseus, Aquila, Pegasus, Taurus, Gemini, Hercules, Virgo, Bootes, Corona Borealis, Canis Major, Hydra, … (enough for 200÷10 = 20 cards).

## Architecture

```
lib/
  main.dart
  app.dart
  theme/app_theme.dart
  models/          # OrbColor, Tube, Level, Move, Progress, Constellation
  game/            # LevelGenerator, GameController, MoveRules, Solver
  services/        # SettingsStore, ProgressStore, AudioService, AdService (stub), Haptics
  screens/         # title, settings, level_select, game, gallery
  widgets/         # Starfield, TubeWidget, OrbPainter, ConstellationCard, …
  data/            # constellation catalog, color/shape palette
test/              # generator solvability 1–200, rules, undo, win, save/load
tool/              # audio synthesis script (WAV/OGG)
assets/audio/
```

- **State:** `ChangeNotifier` / `Listenable` controllers; no heavy state libs.
- **Persistence:** JSON blob in `shared_preferences`; corrupt → defaults.
- **Audio:** Tiny generated SFX (pick, pour, win) + short looping ambient; respect toggles.
- **Ads:** `AdService` interface + no-op implementation.

## Milestones

1. PLAN.md + Flutter project scaffold (`com.noxmidnight.starpuzzle`), portrait, theme.
2. Core models + move rules + generator + solver; unit tests green for 1–200.
3. Screens wired (title → levels → game → win → gallery/settings); progress save/load.
4. Procedural art + animations + synthesized audio; settings persistence.
5. `flutter analyze` clean, `flutter test` green, release APK split-per-abi, GitHub Release `v0.1.0`.

## Delivery

- APK: `flutter build apk --release --split-per-abi` → rename arm64 to `star-puzzle-v0.1.0.apk`
- Tag/release `v0.1.0` on `noxmidnight/star-puzzle` with APK attached
- Emulator optional; widget/unit smoke tests acceptable if emulator impractical
