
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/ai_screen.dart';
import 'package:hotel_reservation_app/ai_service.dart';

import 'fake_ai_service.dart';

Future<void> askGemini(
  WidgetTester tester,
  AiService service,
) async {
  await tester.pumpWidget(
    MaterialApp(
      home: AiScreen(service: service),
    ),
  );

  await tester.enterText(
    find.byType(TextField),
    'Suggest tourist attractions in Kuala Lumpur.',
  );

  await tester.tap(find.text('Ask Gemini'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('displays successful AI response', (tester) async {
    await askGemini(
      tester,
      FakeAiService(answer: 'Visit the Petronas Twin Towers.'),
    );

    expect(
      find.text('Visit the Petronas Twin Towers.'),
      findsOneWidget,
    );
  });

  testWidgets('displays AI error message', (tester) async {
    await askGemini(
      tester,
      FakeAiService(error: AiException('Something went wrong.')),
    );

    expect(find.text('Something went wrong.'), findsOneWidget);
  });

  testWidgets('displays timeout error message', (tester) async {
    await askGemini(
      tester,
      FakeAiService(error: AiException('Timed out.')),
    );

    expect(find.text('Timed out.'), findsOneWidget);
  });
}
