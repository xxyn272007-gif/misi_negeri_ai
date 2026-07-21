import '../../domain/entities/app_user.dart';

class UserModel extends AppUser {
  const UserModel({
    required super.uid,
    required super.isAnonymous,
    required super.createdAt,
  });

  factory UserModel.fromEntity(AppUser user) {
    return UserModel(
      uid: user.uid,
      isAnonymous: user.isAnonymous,
      createdAt: user.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'isAnonymous': isAnonymous,
      'createdAt': createdAt.toIso8601String(),
      'displayName': '',
      'email': '',
      'targetCareer': '',
      'onboardingCompleted': false,
    };
  }
}