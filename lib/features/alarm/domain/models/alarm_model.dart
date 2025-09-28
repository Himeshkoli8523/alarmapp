import 'package:flutter/material.dart';

class AlarmModel {
  final String id; // Unique identifier for each alarm
  final TimeOfDay time; // Alarm time
  final List<bool> days; // Days array [Sun,Mon,Tue,Wed,Thu,Fri,Sat]
  final String soundPath; // Custom sound path or default
  final bool isActive; // Alarm enabled/disabled
  final String label; // Optional alarm label

  const AlarmModel({
    required this.id,
    required this.time,
    required this.days,
    this.soundPath = 'assets/audio/default_alarm.mp3',
    this.isActive = true,
    this.label = '',
  });

  // Convert to map for storage
  Map<String, dynamic> toMap() => {
    'id': id,
    'time': {'hour': time.hour, 'minute': time.minute},
    'days': days,
    'soundPath': soundPath,
    'isActive': isActive,
    'label': label,
  };

  // Create from stored map
  factory AlarmModel.fromMap(Map<String, dynamic> map) {
    final timeMap = map['time'] as Map<String, dynamic>;
    return AlarmModel(
      id: map['id'],
      time: TimeOfDay(hour: timeMap['hour'], minute: timeMap['minute']),
      days: List<bool>.from(map['days']),
      soundPath: map['soundPath'],
      isActive: map['isActive'],
      label: map['label'],
    );
  }
}
