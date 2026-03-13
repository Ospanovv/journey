import 'package:flutter_test/flutter_test.dart';
import 'package:zhambyl_journey_flutter/main.dart';

void main() {
  testWidgets('renders splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const ZhambylJourneyFlutterApp());
    expect(find.text('Zhambyl\nJourney'), findsOneWidget);
  });
}
