import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/mood_entry.dart';
import '../core/constants/app_constants.dart';

class MoodProvider extends ChangeNotifier {
  final List<MoodEntry> _moodHistory = [];
  static const String _storageKey = 'mood_history';

  List<MoodEntry> get moodHistory => List.unmodifiable(_moodHistory);

  MoodProvider() {
    _loadMoodHistory();
  }

  Future<void> _loadMoodHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? jsonString = prefs.getString(_storageKey);
      
      if (jsonString != null) {
        final List<dynamic> jsonList = json.decode(jsonString);
        _moodHistory.clear();
        _moodHistory.addAll(
          jsonList.map((json) => MoodEntry.fromJson(json)).toList(),
        );
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading mood history: $e');
    }
  }

  Future<void> _saveMoodHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = _moodHistory.map((entry) => entry.toJson()).toList();
      await prefs.setString(_storageKey, json.encode(jsonList));
    } catch (e) {
      debugPrint('Error saving mood history: $e');
    }
  }

  void addMood(MoodType mood) {
    final entry = MoodEntry(
      mood: mood,
      timestamp: DateTime.now(),
    );
    
    _moodHistory.insert(0, entry);
    
    if (_moodHistory.length > AppConstants.maxMoodEntries) {
      _moodHistory.removeRange(
        AppConstants.maxMoodEntries,
        _moodHistory.length,
      );
    }
    
    _saveMoodHistory();
    notifyListeners();
  }

  Future<void> clearAll() async {
    _moodHistory.clear();
    await _saveMoodHistory();
    notifyListeners();
  }
}
