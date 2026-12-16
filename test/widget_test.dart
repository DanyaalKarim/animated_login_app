import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week_08/main.dart';

void main() {
  testWidgets('sign up, wrong login, login and logout', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // Sign up: empty form shows errors
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();
    final signUp = find.widgetWithText(FilledButton, 'Sign Up');
    await tester.ensureVisible(signUp);
    await tester.tap(signUp);
    await tester.pumpAndSettle();
    expect(find.text('Name is required'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Test User');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'test@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(2), 'secret123');
    await tester.pumpAndSettle();
    expect(find.text('Name is required'), findsNothing);
    await tester.ensureVisible(signUp);
    await tester.tap(signUp);
    await tester.pumpAndSettle();
    final crossFade = tester.widget<AnimatedCrossFade>(
      find.byType(AnimatedCrossFade),
    );
    expect(crossFade.crossFadeState, CrossFadeState.showSecond);

    // Login: the wrong password shows the error message
    final goToLogin = find.text('Go to Login');
    await tester.ensureVisible(goToLogin);
    await tester.tap(goToLogin);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'test@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'wrong123');
    final login = find.widgetWithText(FilledButton, 'Login');
    await tester.ensureVisible(login);
    await tester.tap(login);
    await tester.pumpAndSettle();
    final error = tester.widget<AnimatedOpacity>(
      find
          .ancestor(
            of: find.text('Wrong email or password'),
            matching: find.byType(AnimatedOpacity),
          )
          .first,
    );
    expect(error.opacity, 1.0);

    // Login with the correct password
    await tester.enterText(find.byType(TextFormField).at(1), 'secret123');
    await tester.ensureVisible(login);
    await tester.tap(login);
    await tester.pumpAndSettle();
    expect(find.text('Hello, Test User!'), findsOneWidget);

    await tester.ensureVisible(find.text('Logout'));
    await tester.tap(find.text('Logout'));
    await tester.pumpAndSettle();
    expect(find.text('Animated Login App'), findsOneWidget);
  });
}
