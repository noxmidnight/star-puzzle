import 'package:audioplayers/audioplayers.dart';

import 'settings_store.dart';

class AudioService {
  AudioService(this._settings);

  final SettingsStore _settings;
  final AudioPlayer _sfx = AudioPlayer();
  final AudioPlayer _music = AudioPlayer();
  bool _ready = false;

  Future<void> init() async {
    if (_ready) return;
    await _sfx.setReleaseMode(ReleaseMode.stop);
    await _music.setReleaseMode(ReleaseMode.loop);
    await _music.setVolume(0.35);
    _ready = true;
    _settings.addListener(_onSettings);
  }

  void _onSettings() {
    if (!_settings.music) {
      _music.stop();
    } else {
      playMusic();
    }
  }

  Future<void> playMusic() async {
    if (!_settings.music) return;
    try {
      final state = _music.state;
      if (state == PlayerState.playing) return;
      await _music.play(AssetSource('audio/ambient.wav'));
    } catch (_) {/* assets may be missing in tests */}
  }

  Future<void> stopMusic() async {
    try {
      await _music.stop();
    } catch (_) {}
  }

  Future<void> pick() => _playSfx('audio/pick.wav');
  Future<void> pour() => _playSfx('audio/pour.wav');
  Future<void> win() => _playSfx('audio/win.wav');

  Future<void> _playSfx(String asset) async {
    if (!_settings.sfx) return;
    try {
      await _sfx.play(AssetSource(asset));
    } catch (_) {}
  }

  Future<void> dispose() async {
    _settings.removeListener(_onSettings);
    await _sfx.dispose();
    await _music.dispose();
  }
}
