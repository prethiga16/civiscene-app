import 'package:flutter_test/flutter_test.dart';

import 'package:civiscene/main.dart';

void main() {
  testWidgets('Civiscene UI renders title and bottom navigation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CivisceneApp());

    expect(find.text('Civiscene'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Report'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
