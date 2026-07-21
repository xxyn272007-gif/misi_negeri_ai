import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/firebase_auth_datasource.dart';

class FirebaseAuthRepository implements AuthRepository {
  final FirebaseAuthDataSource dataSource;

  FirebaseAuthRepository({
    required this.dataSource,
  });

  AppUser _mapUser(User user) {
    return AppUser(
      uid: user.uid,
      isAnonymous: user.isAnonymous,
      createdAt: user.metadata.creationTime ?? DateTime.now(),
    );
  }

  @override
  Future<AppUser> signInAnonymously() async {
    final credential = await dataSource.signInAnonymously();
    return _mapUser(credential.user!);
  }

  @override
  Future<AppUser> registerWithEmail({
    required String email,
    required String password,
  }) async {
    final credential = await dataSource.registerWithEmail(
      email: email,
      password: password,
    );

    return _mapUser(credential.user!);
  }

  @override
  Future<AppUser> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final credential = await dataSource.signInWithEmail(
      email: email,
      password: password,
    );

    return _mapUser(credential.user!);
  }

  @override
  Future<AppUser?> getCurrentUser() async {
    final user = dataSource.getCurrentUser();

    if (user == null) return null;

    return _mapUser(user);
  }

  @override
  Future<void> signOut() async {
    await dataSource.signOut();
  }
}