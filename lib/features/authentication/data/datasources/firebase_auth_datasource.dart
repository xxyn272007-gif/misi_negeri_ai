import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthDataSource {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  // ==========================
  // Anonymous Login
  // ==========================

  Future<UserCredential> signInAnonymously() async {
    return await _firebaseAuth.signInAnonymously();
  }

  // ==========================
  // Email Register
  // ==========================

  Future<UserCredential> registerWithEmail({
    required String email,
    required String password,
  }) async {
    return await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // ==========================
  // Email Login
  // ==========================

  Future<UserCredential> signInWithEmail({
    required String email,
    required String password,
  }) async {
    return await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // ==========================
  // Current User
  // ==========================

  User? getCurrentUser() {
    return _firebaseAuth.currentUser;
  }

  // ==========================
  // Logout
  // ==========================

  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }
}