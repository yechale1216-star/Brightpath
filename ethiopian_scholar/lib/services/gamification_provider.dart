import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../domain/models.dart';

class GamificationProvider with ChangeNotifier {
  int _xp = 0;
  int _level = 1;
  int _streak = 0;
  DateTime? _lastActivityDate;
  List<String> _unlockedBadges = [];

  int get xp => _xp;
  int get level => _level;
  int get streak => _streak;
  List<String> get unlockedBadges => _unlockedBadges;

  GamificationProvider() {
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    _xp = prefs.getInt('user_xp') ?? 0;
    _level = prefs.getInt('user_level') ?? 1;
    _streak = prefs.getInt('user_streak') ?? 0;
    _unlockedBadges = prefs.getStringList('unlocked_badges') ?? [];
    
    final lastDateStr = prefs.getString('last_activity_date');
    if (lastDateStr != null) {
      _lastActivityDate = DateTime.parse(lastDateStr);
    }
    
    _checkStreak();
    notifyListeners();
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('user_xp', _xp);
    await prefs.setInt('user_level', _level);
    await prefs.setInt('user_streak', _streak);
    await prefs.setStringList('unlocked_badges', _unlockedBadges);
    if (_lastActivityDate != null) {
      await prefs.setString('last_activity_date', _lastActivityDate!.toIso8601String());
    }
  }

  void addXp(int amount) {
    _xp += amount;
    _checkLevelUp();
    _updateActivity();
    _saveData();
    notifyListeners();
  }

  void _checkLevelUp() {
    int newLevel = (_xp / 1000).floor() + 1;
    if (newLevel > _level) {
      _level = newLevel;
      // Trigger level up animation/dialog logic could be here
    }
  }

  void _updateActivity() {
    final now = DateTime.now();
    if (_lastActivityDate == null) {
      _streak = 1;
    } else {
      final difference = now.difference(_lastActivityDate!).inDays;
      if (difference == 1) {
        _streak += 1;
      } else if (difference > 1) {
        _streak = 1;
      }
    }
    _lastActivityDate = now;
    _checkBadges();
  }

  void _checkStreak() {
    if (_lastActivityDate == null) return;
    final now = DateTime.now();
    final difference = now.difference(_lastActivityDate!).inDays;
    if (difference > 1) {
      _streak = 0;
      _saveData();
    }
  }

  void _checkBadges() {
    // Example badge logic
    if (_streak >= 7 && !_unlockedBadges.contains('7_day_warrior')) {
      _unlockedBadges.add('7_day_warrior');
    }
    if (_level >= 5 && !_unlockedBadges.contains('high_achiever')) {
      _unlockedBadges.add('high_achiever');
    }
    if (_xp >= 10000 && !_unlockedBadges.contains('legendary_learner')) {
      _unlockedBadges.add('legendary_learner');
    }
  }

  void unlockBadge(String badgeId) {
    if (!_unlockedBadges.contains(badgeId)) {
      _unlockedBadges.add(badgeId);
      _saveData();
      notifyListeners();
    }
  }
}
