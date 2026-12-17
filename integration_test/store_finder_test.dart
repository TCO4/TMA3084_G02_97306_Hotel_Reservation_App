
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:hotel_reservation_app/map_screen.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('User can select a store in Store Finder', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: MapScreen(
          requestLocation: false,
          loadMapTiles: false,
        ),
      ),
    );

    await tester.pump();

    expect(find.text('Campus Mart'), findsWidgets);
    expect(find.text('Book Corner'), findsWidgets);
    expect(find.text('Coffee Stop'), findsWidgets);

    await tester.tap(find.byType(ListTile).first);

    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Selected: Campus Mart'), findsOneWidget);
  });
}
