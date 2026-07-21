class AppUser {
  final String uid;
  final bool isAnonymous;
  final DateTime createdAt;

  const AppUser({
    required this.uid,
    required this.isAnonymous,
    required this.createdAt,
  });
}