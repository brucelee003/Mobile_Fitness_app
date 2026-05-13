import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String? uid;

  DatabaseService({this.uid});

  // User collection reference
  CollectionReference get usersCollection => _db.collection('users');

  // Update user data
  Future<void> updateUserData({
    required String name,
    required String email,
    required double weight,
    required double height,
    required int age,
  }) async {
    await usersCollection.doc(uid).set({
      'name': name,
      'email': email,
      'weight': weight,
      'height': height,
      'age': age,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // Workouts collection
  CollectionReference get workoutsCollection => _db.collection('workouts');

  // Add a workout
  Future<void> addWorkout({
    required String type,
    required int durationSeconds,
    required double caloriesBurned,
  }) async {
    await workoutsCollection.add({
      'userId': uid,
      'type': type,
      'durationSeconds': durationSeconds,
      'caloriesBurned': caloriesBurned,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  // Get user's workouts
  Stream<QuerySnapshot> get workoutsStream {
    return workoutsCollection
        .where('userId', isEqualTo: uid)
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  // Steps collection
  CollectionReference get stepsCollection => _db.collection('steps');

  // Log daily steps
  Future<void> logSteps(int steps) async {
    String today = DateTime.now().toIso8601String().split('T')[0];
    return await stepsCollection.doc("${uid}_$today").set({
      'userId': uid,
      'date': today,
      'steps': steps,
      'timestamp': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // Calories collection
  CollectionReference get caloriesCollection => _db.collection('calories');

  // Log calorie intake
  Future<void> logCalorieIntake({
    required String mealType,
    required double calories,
    required String description,
  }) async {
    await caloriesCollection.add({
      'userId': uid,
      'mealType': mealType,
      'calories': calories,
      'description': description,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  // BMI History collection
  CollectionReference get bmiCollection => _db.collection('bmi_history');

  // Log BMI record
  Future<void> logBMI({
    required double weight,
    required double height,
    required double bmi,
  }) async {
    await bmiCollection.add({
      'userId': uid,
      'weight': weight,
      'height': height,
      'bmi': bmi,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}
