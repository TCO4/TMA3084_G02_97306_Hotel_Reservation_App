
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/room_list_page.dart';
import 'package:hotel_reservation_app/room_type.dart';

void main() {
  Widget createTestApp() {
    return const MaterialApp(
      home: RoomListPage(
        preferred: RoomPreference.double,
        guests: 2,
        checkIn: '27/12/2026',
      ),
    );
  }

  group('Room List Widget Tests', () {
    testWidgets('Displays all three room types', (tester) async {
      await tester.pumpWidget(createTestApp());

      expect(find.text('Single Room'), findsOneWidget);
      expect(find.text('Double Room'), findsOneWidget);
      expect(find.text('Family Room'), findsOneWidget);
    });

    testWidgets('Displays booking details and preferred room',
        (tester) async {
      await tester.pumpWidget(createTestApp());

      expect(find.text('2 guests'), findsOneWidget);
      expect(find.text('Check-in 27/12/2026'), findsOneWidget);

      final panelList = tester.widget<ExpansionPanelList>(
        find.byType(ExpansionPanelList),
      );

      // Double Room starts expanded.
      expect(panelList.children[1].isExpanded, isTrue);

      // Single and Family Rooms start collapsed.
      expect(panelList.children[0].isExpanded, isFalse);
      expect(panelList.children[2].isExpanded, isFalse);
    });
  });
}
