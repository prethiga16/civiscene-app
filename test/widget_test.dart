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

      // MainShell bottom navigation & Home Dashboard sections should be visible
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Explore'), findsOneWidget);
      expect(find.text('Report'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);
      expect(find.text('Welcome back, Alex Citizen!'), findsOneWidget);
      expect(find.text('Test Your Civic Knowledge'), findsOneWidget);
      expect(find.text('Civic Rights'), findsOneWidget);

      final dashboardScrollable = find.byType(Scrollable).first;
      await tester.scrollUntilVisible(
        find.text('Civic Duties'),
        200,
        scrollable: dashboardScrollable,
      );
      expect(find.text('Civic Duties'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Government Services'),
        200,
        scrollable: dashboardScrollable,
      );
      expect(find.text('Government Services'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Scenarios'),
        200,
        scrollable: dashboardScrollable,
      );
      expect(find.text('Scenarios'), findsOneWidget);
    },
  );
}
