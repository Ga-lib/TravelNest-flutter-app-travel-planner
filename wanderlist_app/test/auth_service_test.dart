import 'package:flutter_test/flutter_test.dart';
import 'package:wanderlist_app/services/auth_service.dart';

void main() {
  setUp(AuthService.reset);

  test('demo account exists', () {
    expect(AuthService.login('demo', 'travel123'), isNull);
    expect(AuthService.currentUser?.username, 'demo');
  });

  test('usernames are case-insensitive and trimmed', () {
    expect(AuthService.login('  DEMO ', 'travel123'), isNull);
  });

  test('sign-up rules', () {
    String? check(String name, String user, String pass, [String? confirm]) =>
        AuthService.validateSignUp(
          fullName: name,
          username: user,
          password: pass,
          confirmPassword: confirm ?? pass,
        );

    expect(check('', 'rahim', 'secret1'), 'Please enter your full name.');
    expect(check('Rahim', 'ra', 'secret1'),
        'Username must be at least 3 characters.');
    expect(check('Rahim', 'ra him', 'secret1'), contains('letters, numbers'));
    expect(check('Rahim', 'demo', 'secret1'), 'That username is already taken.');
    expect(check('Rahim', 'rahim', '123'), contains('at least 6'));
    expect(check('Rahim', 'rahim', 'secret1', 'secret2'),
        'Passwords do not match.');
    expect(check('Rahim', 'rahim', 'secret1'), isNull);
  });

  test('a new account can log out and log in again', () {
    expect(
      AuthService.signUp(
        fullName: 'Rahim Uddin',
        username: 'rahim',
        password: 'secret1',
        confirmPassword: 'secret1',
      ),
      isNull,
    );
    AuthService.logout();
    expect(AuthService.currentUser, isNull);
    expect(AuthService.login('rahim', 'wrong'), 'Wrong username or password.');
    expect(AuthService.login('rahim', 'secret1'), isNull);
    expect(AuthService.currentUser?.fullName, 'Rahim Uddin');
  });

  test('display name can be changed', () {
    AuthService.login('demo', 'travel123');
    AuthService.updateFullName('  Elina C. ');
    expect(AuthService.currentUser?.fullName, 'Elina C.');
    AuthService.updateFullName('   ');
    expect(AuthService.currentUser?.fullName, 'Elina C.');
  });
}
