import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';

enum MoodType {
  happy,
  neutral,
  sad,
}

class MoodEntry {
  final MoodType mood;
  final DateTime timestamp;

  MoodEntry({
    required this.mood,
    required this.timestamp,
  });

  Color get accentColor {
    switch (mood) {
      case MoodType.happy:
        return AppConstants.happyColor;
      case MoodType.neutral:
        return AppConstants.neutralColor;
      case MoodType.sad:
        return AppConstants.sadColor;
    }
  }

  String get moodName {
    switch (mood) {
      case MoodType.happy:
        return 'Happy';
      case MoodType.neutral:
        return 'Neutral';
      case MoodType.sad:
        return 'Sad';
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'mood': mood.index,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory MoodEntry.fromJson(Map<String, dynamic> json) {
    return MoodEntry(
      mood: MoodType.values[json['mood'] as int],
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }
}
