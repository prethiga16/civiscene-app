import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:civiscene/main.dart';

void main() {
  testWidgets(
    'Splash -> Onboarding -> Login with validation and authentication',
    (WidgetTester tester) async {
      await tester.pumpWidget(const CivisceneApp());

      // Splash screen
      expect(find.text('Civiscene'), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 2600));
      await tester.pumpAndSettle();

      // Onboarding -> Skip to Login
      expect(find.text('Know Your Rights'), findsOneWidget);
      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();

      // Login screen validation check
      expect(find.text('Welcome Back'), findsOneWidget);
      await tester.tap(find.text('Login'));
      await tester.pump();
      expect(find.text('Please enter your email address.'), findsOneWidget);
      expect(find.text('Please enter your password.'), findsOneWidget);

      // Login with demo credentials
      await tester.enterText(
        find.byType(TextFormField).at(0),
        'demo@civiscene.app',
      );
      await tester.enterText(
        find.byType(TextFormField).at(1),
        'Password123',
      );
      await tester.tap(find.text('Login'));
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();

      // MainShell 5-tab bottom navigation should be visible
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Explore'), findsOneWidget);
      expect(find.text('Scenarios'), findsWidgets);
      expect(find.text('Quiz'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);

      // Verify tapping Quiz tab opens the interactive quiz (100 questions)
      await tester.tap(find.text('Quiz'));
      await tester.pumpAndSettle();
      expect(find.text('Question 1 of 100'), findsOneWidget);

      // Verify tapping Scenarios tab opens scenarios (30 total)
      await tester.tap(find.text('Scenarios').last);
      await tester.pumpAndSettle();
      expect(find.text('Riding Without a Helmet'), findsOneWidget);

      // Verify tapping Profile tab shows signed-in user and Sign Out
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();
      expect(find.text('Sign Out'), findsOneWidget);
    },
  );
}
