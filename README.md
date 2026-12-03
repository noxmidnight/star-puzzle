# Star Puzzle: Constellations

A fair color-sort puzzle for Android (portrait). Pour matching star-orbs between tubes, light constellation stars as you clear levels, and collect the night sky.

**Package:** `com.noxmidnight.starpuzzle`  
**Version:** `0.1.0+1`  
**Owner:** [noxmidnight](https://github.com/noxmidnight)

## Features

- 200 deterministic, solvable levels (seeded scramble from solved state)
- 20 real constellations × 10 levels each
- Unlimited undo, free restart, music / SFX / vibration toggles
- Colorblind-friendly orb shapes
- No forced mid-play ads (AdService stub for later AdMob)
- Procedural art + tiny generated audio (clean licensing)

## Plan

See [docs/PLAN.md](docs/PLAN.md).

## Develop

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

## Release APK

```bash
flutter build apk --release --split-per-abi
# arm64 artifact: build/app/outputs/flutter-apk/app-arm64-v8a-release.apk
```

## Privacy

Privacy policy link is a placeholder (`https://example.com/star-puzzle-privacy`) until a real policy is published.
