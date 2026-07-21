import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/user_model.dart';
import '../../domain/entities/app_user.dart';
import 'auth_provider.dart';
import 'firestore_controller.dart';

final authControllerProvider =
    StateNotifierProvider<AuthController, AsyncValue<AppUser?>>((ref) {
  return AuthController(ref);
});

class AuthController extends StateNotifier<AsyncValue<AppUser?>> {
  final Ref ref;

  AuthController(this.ref) : super(const AsyncValue.data(null));

  Future<void> signInAnonymously() async {
    state = const AsyncValue.loading();

    try {
      final repository = ref.read(authRepositoryProvider);

      final user = await repository.signInAnonymously();

      final firestoreController = ref.read(firestoreControllerProvider);

      await firestoreController.createUser(
        UserModel.fromEntity(user),
      );

      state = AsyncValue.data(user);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }

  Future<void> checkCurrentUser() async {
    try {
      final repository = ref.read(authRepositoryProvider);

      final user = await repository.getCurrentUser();

      state = AsyncValue.data(user);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }

  Future<void> signOut() async {
    final repository = ref.read(authRepositoryProvider);

    await repository.signOut();

    state = const AsyncValue.data(null);
  }
}