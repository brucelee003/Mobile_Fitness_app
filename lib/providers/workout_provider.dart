import 'package:flutter/material.dart';
import '../services/database_service.dart';

class WorkoutProvider with ChangeNotifier {
  final String uid;
  late final DatabaseService _db;

  WorkoutProvider({required this.uid}) {
    _db = DatabaseService(uid: uid);
  }

  // Save workout session
  Future<void> saveWorkout({
    required String type,
    required int durationSeconds,
    required double caloriesBurned,
  }) async {
    await _db.addWorkout(
      type: type,
      durationSeconds: durationSeconds,
      caloriesBurned: caloriesBurned,
    );
    notifyListeners();
  }

  // Get workouts stream
  Stream get workoutsStream => _db.workoutsStream;
}
