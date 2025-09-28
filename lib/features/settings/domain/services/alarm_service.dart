import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';

class AlarmService {
  final AudioPlayer _player = AudioPlayer();
  bool _isPlaying = false;

  Future<void> playDefaultAlarm(double volume) async {
    try {
      if (_isPlaying) {
        await stopAlarm();
        return;
      }

      await _player.setAsset('assets/audio/alarm1.mp3');
      await _player.setVolume(volume);
      await _player.play();
      _isPlaying = true;

      // Vibrate if enabled
      await HapticFeedback.vibrate();
    } catch (e) {
      _isPlaying = false;
      rethrow;
    }
  }

  Future<void> stopAlarm() async {
    try {
      await _player.stop();
      _isPlaying = false;
    } catch (e) {
      rethrow;
    }
  }

  void dispose() {
    _player.dispose();
  }

  bool get isPlaying => _isPlaying;
}
