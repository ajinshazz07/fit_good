import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WorkoutProvider extends ChangeNotifier {
  final Set<String> _selectedWorkouts = {};

  WorkoutProvider() {
    _loadSelectedWorkouts(); // Load saved workouts on app start
  }

  void toggleWorkout(String workout) async {
    if (_selectedWorkouts.contains(workout)) {
      _selectedWorkouts.remove(workout);
    } else {
      _selectedWorkouts.add(workout);
    }
    notifyListeners();
    await _saveSelectedWorkouts();
  }

  Set<String> get selectedWorkouts => _selectedWorkouts;

  Future<void> _saveSelectedWorkouts() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList('selectedWorkouts', _selectedWorkouts.toList());
  }

  Future<void> _loadSelectedWorkouts() async {
    final prefs = await SharedPreferences.getInstance();
    final savedWorkouts = prefs.getStringList('selectedWorkouts') ?? [];
    _selectedWorkouts.addAll(savedWorkouts);
    notifyListeners();
  }
}
