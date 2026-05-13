import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';
import '../services/database_service.dart';

class UserProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  User? _user;
  Map<String, dynamic>? _userData;
  
  User? get user => _user;
  Map<String, dynamic>? get userData => _userData;
  bool get isAuthenticated => _user != null;

  UserProvider() {
    _authService.userStream.listen((user) {
      _user = user;
      if (user != null) {
        _listenToUserData(user.uid);
      } else {
        _userData = null;
        notifyListeners();
      }
    });
  }

  void _listenToUserData(String uid) {
    DatabaseService(uid: uid).usersCollection.doc(uid).snapshots().listen((doc) {
      if (doc.exists) {
        _userData = doc.data() as Map<String, dynamic>?;
        notifyListeners();
      }
    });
  }

  // Login
  Future<void> login(String email, String password) async {
    UserCredential? credential = await _authService.login(email, password);
    if (credential?.user != null) {
      // Ensure user data exists in Firestore
      await DatabaseService(uid: credential!.user!.uid).updateUserData(
        name: credential.user!.displayName ?? email.split('@')[0],
        email: email,
        weight: 0,
        height: 0,
        age: 0,
      );
    }
  }

  // Signup
  Future<void> signup(String email, String password, String name) async {
    debugPrint("Starting Auth Signup for $email...");
    UserCredential? credential = await _authService.signup(email, password);
    
    if (credential?.user != null) {
      debugPrint("Auth successful. Initializing User Document in Firestore for UID: ${credential!.user!.uid}...");
      try {
        await DatabaseService(uid: credential.user!.uid).updateUserData(
          name: name,
          email: email,
          weight: 0,
          height: 0,
          age: 0,
        );
        debugPrint("Firestore User Document created successfully.");
      } catch (e) {
        debugPrint("Firestore Error during signup: $e");
        rethrow; // Pass it to the UI
      }
    }
  }

  // Sign out
  Future<void> signOut() async {
    await _authService.signOut();
  }
}
