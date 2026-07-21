import '../datasources/firestore_user_datasource.dart';
import '../models/user_model.dart';

class FirestoreUserRepository {
  final FirestoreUserDataSource dataSource;

  const FirestoreUserRepository({
    required this.dataSource,
  });

  Future<void> createUser(UserModel user) async {
    await dataSource.createUser(user);
  }
}