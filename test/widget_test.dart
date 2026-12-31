import 'package:flutter_test/flutter_test.dart';

import 'package:civiscene/main.dart';

void main() {
  testWidgets('Civiscene splash screen displays logo, tagline, and navigates', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CivisceneApp());

    // Splash screen content
    expect(find.text('Civiscene'), findsOneWidget);
    expect(
      find.text('Know Your Rights. Understand Your Duties.'),
      findsOneWidget,
    );
    expect(find.text('Loading...'), findsOneWidget);

    // Advance past the splash timer and transition
    await tester.pump(const Duration(milliseconds: 2600));
    await tester.pumpAndSettle();

    // MainShell bottom navigation should now be visible
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Report'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
