import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/repositories/auth_repository.dart';
import 'auth_state.dart';

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repository;

  AuthNotifier(this._repository) : super(const AuthState());

  Future<void> signInAnonymously() async {
    try {
      state = state.copyWith(
        isLoading: true,
        error: null,
      );

      final user = await _repository.signInAnonymously();

      state = state.copyWith(
        isLoading: false,
        user: user,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> checkCurrentUser() async {
    final user = await _repository.getCurrentUser();

    state = state.copyWith(
      user: user,
    );
  }

  Future<void> signOut() async {
    await _repository.signOut();

    state = const AuthState();
  }
}