import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:wanderlist_app/main.dart';
import 'package:wanderlist_app/screens/faq_screen.dart';
import 'package:wanderlist_app/services/auth_service.dart';
import 'package:wanderlist_app/services/data_service.dart';
import 'package:wanderlist_app/services/settings_service.dart';

Future<void> _login(WidgetTester tester, String user, String pass) async {
  await tester.enterText(find.byType(TextField).first, user);
  await tester.enterText(find.byType(TextField).last, pass);
  await tester.tap(find.text('LOGIN'));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    AuthService.reset();
    SettingsService.reset();
    DataService.clearSavedPlaces();
  });

  testWidgets('shows the login screen', (tester) async {
    await tester.pumpWidget(const TravelNestApp());

    expect(find.text('TravelNest'), findsOneWidget);
    expect(find.text('USERNAME'), findsOneWidget);
    expect(find.text('PASSWORD'), findsOneWidget);
    expect(find.text('LOGIN'), findsOneWidget);
    expect(find.text('SIGN UP'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
  });

  testWidgets('demo account logs in to the home screen', (tester) async {
    await tester.pumpWidget(const TravelNestApp());
    await _login(tester, 'demo', 'travel123');

    expect(find.text('Search for a place...'), findsOneWidget);
  });

  testWidgets('wrong password shows an error and stays on login',
      (tester) async {
    await tester.pumpWidget(const TravelNestApp());
    await _login(tester, 'demo', 'nope');

    expect(find.byKey(const Key('login-error')), findsOneWidget);
    expect(find.text('Wrong username or password.'), findsOneWidget);
    expect(find.text('Search for a place...'), findsNothing);
  });

  testWidgets('empty fields show an error', (tester) async {
    await tester.pumpWidget(const TravelNestApp());
    await tester.tap(find.text('LOGIN'));
    await tester.pump();

    expect(find.text('Please enter your username and password.'),
        findsOneWidget);
  });

  testWidgets('sign up creates an account and opens home', (tester) async {
    await tester.pumpWidget(const TravelNestApp());
    await tester.tap(find.text('SIGN UP'));
    await tester.pumpAndSettle();

    expect(find.text('Create your account'), findsOneWidget);
    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'Rahim Uddin');
    await tester.enterText(fields.at(1), 'rahim');
    await tester.enterText(fields.at(2), 'secret1');
    await tester.enterText(fields.at(3), 'secret1');
    await tester.ensureVisible(find.text('CREATE ACCOUNT'));
    await tester.tap(find.text('CREATE ACCOUNT'));
    await tester.pumpAndSettle();

    expect(find.text('Search for a place...'), findsOneWidget);
    expect(AuthService.currentUser?.fullName, 'Rahim Uddin');
  });

  testWidgets('sign up rejects mismatched passwords', (tester) async {
    await tester.pumpWidget(const TravelNestApp());
    await tester.tap(find.text('SIGN UP'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'Rahim Uddin');
    await tester.enterText(fields.at(1), 'rahim');
    await tester.enterText(fields.at(2), 'secret1');
    await tester.enterText(fields.at(3), 'secret2');
    await tester.ensureVisible(find.text('CREATE ACCOUNT'));
    await tester.tap(find.text('CREATE ACCOUNT'));
    await tester.pump();

    expect(find.text('Passwords do not match.'), findsOneWidget);
    expect(AuthService.currentUser, isNull);
  });

  testWidgets('profile opens FAQ and Settings, and a new name shows',
      (tester) async {
    await tester.pumpWidget(const TravelNestApp());
    await _login(tester, 'demo', 'travel123');

    await tester.tap(find.byIcon(Icons.person));
    await tester.pumpAndSettle();
    expect(find.text('Elina Clark'), findsOneWidget);

    await tester.tap(find.text('FAQ'));
    await tester.pumpAndSettle();
    expect(find.text(faqItems.first.question), findsOneWidget);
    await tester.tap(find.text(faqItems.first.question));
    await tester.pumpAndSettle();
    expect(find.text(faqItems.first.answer), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('settings-name')), 'Elina C.');
    await tester.tap(find.text('SAVE'));
    await tester.pump();
    expect(find.text('Name updated.'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    expect(find.text('Elina C.'), findsOneWidget);
  });

  testWidgets('settings switch hides phone numbers', (tester) async {
    await tester.pumpWidget(const TravelNestApp());
    await _login(tester, 'demo', 'travel123');
    await tester.tap(find.byIcon(Icons.person));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byType(Switch));
    await tester.tap(find.byType(Switch));
    await tester.pump();
    expect(SettingsService.showPhoneNumbers.value, isFalse);
  });
}
