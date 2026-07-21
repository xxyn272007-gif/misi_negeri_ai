import '../entities/app_user.dart';

abstract class AuthRepository {
  // ==========================
  // Anonymous
  // ==========================

  Future<AppUser> signInAnonymously();

  // ==========================
  // Email Authentication
  // ==========================

  Future<AppUser> registerWithEmail({
    required String email,
    required String password,
  });

  Future<AppUser> signInWithEmail({
    required String email,
    required String password,
  });

  // ==========================
  // Current User
  // ==========================

  Future<AppUser?> getCurrentUser();

  // ==========================
  // Logout
  // ==========================

  Future<void> signOut();
}