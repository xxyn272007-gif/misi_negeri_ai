import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/user_model.dart';
import 'firestore_provider.dart';

final firestoreControllerProvider = Provider<FirestoreController>((ref) {
  return FirestoreController(ref);
});

class FirestoreController {
  final Ref ref;

  FirestoreController(this.ref);

  Future<void> createUser(UserModel user) async {
    final repository = ref.read(firestoreUserRepositoryProvider);

    await repository.createUser(user);
  }
}