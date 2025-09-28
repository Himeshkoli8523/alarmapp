import 'package:just_audio/just_audio.dart';

class AlarmService {
  final _player = AudioPlayer();

  Future<void> playDefaultAlarm(double volume) async {
    try {
      await _player.setAsset('assets/sounds/default_alarm.mp3');
      await _player.setVolume(volume);
      await _player.play();
    } catch (e) {
      print('Error playing alarm: $e');
    }
  }

  Future<void> stopAlarm() async {
    await _player.stop();
  }

  void dispose() {
    _player.dispose();
  }
}
