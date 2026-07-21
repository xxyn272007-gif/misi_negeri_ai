import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';

class SignInAnonymouslyUseCase {
  final AuthRepository repository;

  const SignInAnonymouslyUseCase(this.repository);

  Future<AppUser> call() async {
    return repository.signInAnonymously();
  }
}