class AppUser {
  final String username;
  final String fullName;

  const AppUser({required this.username, required this.fullName});

  AppUser copyWith({String? fullName}) {
    return AppUser(username: username, fullName: fullName ?? this.fullName);
  }
}
