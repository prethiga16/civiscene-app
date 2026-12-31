import 'package:flutter_test/flutter_test.dart';

import 'package:civiscene/main.dart';

void main() {
  testWidgets(
    'Splash transitions to 3 welcome screens with Next, Skip, and Get Started',
    (WidgetTester tester) async {
      await tester.pumpWidget(const CivisceneApp());

      // Splash screen
      expect(find.text('Civiscene'), findsOneWidget);
      expect(
        find.text('Know Your Rights. Understand Your Duties.'),
        findsOneWidget,
      );

      // Transition to OnboardingScreen
      await tester.pump(const Duration(milliseconds: 2600));
      await tester.pumpAndSettle();

      // Slide 1
      expect(find.text('Know Your Rights'), findsOneWidget);
      expect(find.text('Skip'), findsOneWidget);
      expect(find.text('Next'), findsOneWidget);

      // Tap Next -> Slide 2
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Understand Your Duties'), findsOneWidget);

      // Tap Next -> Slide 3
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Shape Your City'), findsOneWidget);
      expect(find.text('Get Started'), findsOneWidget);

      // Tap Get Started -> MainShell
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Explore'), findsOneWidget);
      expect(find.text('Report'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);
    },
  );
}
