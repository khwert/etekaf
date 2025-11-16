import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DhikrProvider with ChangeNotifier {
  Map<String, int> _dhikrCounts = {};

  Map<String, int> get dhikrCounts => _dhikrCounts;

  DhikrProvider() {
    _loadDhikrs();
  }

  Future<void> _loadDhikrs() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys();

    _dhikrCounts = {
      for (var key in keys)
        if (prefs.get(key) is int) key: prefs.getInt(key) ?? 0
    };

    notifyListeners();
  }

  Future<void> saveDhikr(String dhikrName) async {
    final prefs = await SharedPreferences.getInstance();
    if (!_dhikrCounts.containsKey(dhikrName)) {
      _dhikrCounts[dhikrName] = 0;
      await prefs.setInt(dhikrName, 0);
      notifyListeners();
    }
  }

  Future<void> updateDhikrCount(String dhikrName) async {
    final prefs = await SharedPreferences.getInstance();
    if (_dhikrCounts.containsKey(dhikrName)) {
      _dhikrCounts[dhikrName] = (_dhikrCounts[dhikrName] ?? 0) + 1;
      await prefs.setInt(dhikrName, _dhikrCounts[dhikrName]!);
      notifyListeners();
    }
  }

  Future<void> decrementDhikrCount(String dhikrName) async {
    final prefs = await SharedPreferences.getInstance();
    if (_dhikrCounts.containsKey(dhikrName)) {
      if (_dhikrCounts[dhikrName]! > 0) {
        _dhikrCounts[dhikrName] = (_dhikrCounts[dhikrName]! - 1);
        await prefs.setInt(dhikrName, _dhikrCounts[dhikrName]!);
        notifyListeners();
      }
    }
  }

  Future<void> resetDhikrCount(String dhikrName) async {
    final prefs = await SharedPreferences.getInstance();
    if (_dhikrCounts.containsKey(dhikrName)) {
      _dhikrCounts[dhikrName] = 0;
      await prefs.setInt(dhikrName, 0);
      notifyListeners();
    }
  }

  Future<void> deleteDhikr(String dhikrName) async {
    final prefs = await SharedPreferences.getInstance();
    if (_dhikrCounts.containsKey(dhikrName)) {
      _dhikrCounts.remove(dhikrName);
      await prefs.remove(dhikrName);
      notifyListeners();
    }
  }
}
