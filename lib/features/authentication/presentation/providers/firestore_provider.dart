import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/firestore_user_datasource.dart';
import '../../data/repositories/firestore_user_repository.dart';

final firestoreUserDataSourceProvider =
    Provider<FirestoreUserDataSource>((ref) {
  return FirestoreUserDataSource();
});

final firestoreUserRepositoryProvider =
    Provider<FirestoreUserRepository>((ref) {
  return FirestoreUserRepository(
    dataSource: ref.read(firestoreUserDataSourceProvider),
  );
});