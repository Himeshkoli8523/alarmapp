import 'package:flutter/material.dart';
import '../../domain/services/alarm_service.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  double _volume = 0.5;
  bool _vibrate = true;
  bool _isPlaying = false;
  final _alarmService = AlarmService();

  void _toggleSound() {
    setState(() {
      _isPlaying = !_isPlaying;
      if (_isPlaying) {
        _alarmService.playDefaultAlarm(_volume);
      } else {
        _alarmService.stopAlarm();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Volume', style: Theme.of(context).textTheme.titleLarge),
                  Slider(
                    value: _volume,
                    onChanged: (value) => setState(() => _volume = value),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: SwitchListTile(
              title: const Text('Vibrate'),
              value: _vibrate,
              onChanged: (value) => setState(() => _vibrate = value),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _toggleSound,
            icon: Icon(_isPlaying ? Icons.stop : Icons.play_arrow),
            label: Text(_isPlaying ? 'Stop Sound' : 'Test Sound'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _alarmService.stopAlarm();
    _alarmService.dispose();
    super.dispose();
  }
}
