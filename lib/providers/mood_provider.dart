import 'package:flutter/foundation.dart';
import '../models/mood_entry.dart';
import '../core/constants/app_constants.dart';

class MoodProvider extends ChangeNotifier {
  final List<MoodEntry> _moodHistory = [];

  List<MoodEntry> get moodHistory => List.unmodifiable(_moodHistory);

  void addMood(MoodType mood) {
    final entry = MoodEntry(
      mood: mood,
      timestamp: DateTime.now(),
    );
    
    _moodHistory.insert(0, entry);
    
    // Keep only the latest 7 entries
    if (_moodHistory.length > AppConstants.maxMoodEntries) {
      _moodHistory.removeRange(
        AppConstants.maxMoodEntries,
        _moodHistory.length,
      );
    }
    
    notifyListeners();
  }
}
