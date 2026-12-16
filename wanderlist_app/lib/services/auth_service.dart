import '../models/app_user.dart';

/// Keeps registered accounts in memory for the current app session.
///
/// A demo account is created on start so the app can be tried right away:
/// username `demo`, password `travel123`.
class AuthService {
  static const int minPasswordLength = 6;

  static final Map<String, AppUser> _users = {};
  static final Map<String, String> _passwords = {};
  static AppUser? _currentUser;

  static AppUser? get currentUser => _currentUser;

  static void _seedDemoUser() {
    if (_users.isEmpty) {
      _users['demo'] = const AppUser(username: 'demo', fullName: 'Elina Clark');
      _passwords['demo'] = 'travel123';
    }
  }

  /// Returns an error message, or null when the details are valid.
  static String? validateSignUp({
    required String fullName,
    required String username,
    required String password,
    required String confirmPassword,
  }) {
    _seedDemoUser();
    final name = fullName.trim();
    final user = username.trim().toLowerCase();

    if (name.isEmpty) return 'Please enter your full name.';
    if (user.length < 3) return 'Username must be at least 3 characters.';
    if (!RegExp(r'^[a-z0-9_.]+$').hasMatch(user)) {
      return 'Username can only use letters, numbers, "_" and ".".';
    }
    if (_users.containsKey(user)) return 'That username is already taken.';
    if (password.length < minPasswordLength) {
      return 'Password must be at least $minPasswordLength characters.';
    }
    if (password != confirmPassword) return 'Passwords do not match.';
    return null;
  }

  /// Creates the account and signs the user in. Returns an error message
  /// when the details are invalid.
  static String? signUp({
    required String fullName,
    required String username,
    required String password,
    required String confirmPassword,
  }) {
    final error = validateSignUp(
      fullName: fullName,
      username: username,
      password: password,
      confirmPassword: confirmPassword,
    );
    if (error != null) return error;

    final user = username.trim().toLowerCase();
    _users[user] = AppUser(username: user, fullName: fullName.trim());
    _passwords[user] = password;
    _currentUser = _users[user];
    return null;
  }

  /// Signs in. Returns an error message when the details are wrong.
  static String? login(String username, String password) {
    _seedDemoUser();
    final user = username.trim().toLowerCase();
    if (user.isEmpty || password.isEmpty) {
      return 'Please enter your username and password.';
    }
    if (!_users.containsKey(user) || _passwords[user] != password) {
      return 'Wrong username or password.';
    }
    _currentUser = _users[user];
    return null;
  }

  static void updateFullName(String fullName) {
    final current = _currentUser;
    final name = fullName.trim();
    if (current == null || name.isEmpty) return;
    final updated = current.copyWith(fullName: name);
    _users[current.username] = updated;
    _currentUser = updated;
  }

  static void logout() {
    _currentUser = null;
  }

  /// Clears every account except the demo one. Used by tests.
  static void reset() {
    _users.clear();
    _passwords.clear();
    _currentUser = null;
    _seedDemoUser();
  }
}
