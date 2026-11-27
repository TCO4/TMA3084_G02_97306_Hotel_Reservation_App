
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/booking_form_page.dart';
import 'package:hotel_reservation_app/room_type.dart';

void main() {
  Widget createTestApp() {
    return const MaterialApp(
      home: BookingFormPage(),
    );
  }

  group('Booking Form Widget Tests', () {
    testWidgets('Displays all booking form fields', (tester) async {
      await tester.pumpWidget(createTestApp());

      expect(find.text('Guest name'), findsOneWidget);
      expect(find.text('Phone number'), findsOneWidget);
      expect(find.text('Choose check-in date'), findsOneWidget);
      expect(find.text('Reserve'), findsOneWidget);
    });

    testWidgets('Shows validation errors when form is empty',
        (tester) async {
      await tester.pumpWidget(createTestApp());

      await tester.tap(find.text('Reserve'));
      await tester.pumpAndSettle();

      expect(find.text('Please enter your name'), findsOneWidget);
      expect(find.text('Please enter your phone number'), findsOneWidget);
      expect(find.text('Choose a check-in date'), findsOneWidget);
      expect(find.text('Please accept the hotel policy'), findsOneWidget);
    });

    testWidgets('Rejects a name shorter than 3 characters',
        (tester) async {
      await tester.pumpWidget(createTestApp());

      await tester.enterText(
        find.byType(TextFormField).at(0),
        'Al',
      );

      await tester.tap(find.text('Reserve'));
      await tester.pumpAndSettle();

      expect(
        find.text('Name must have at least 3 characters'),
        findsOneWidget,
      );
    });

    testWidgets('Rejects an invalid phone number', (tester) async {
      await tester.pumpWidget(createTestApp());

      await tester.enterText(
        find.byType(TextFormField).at(0),
        'Bruce',
      );

      await tester.enterText(
        find.byType(TextFormField).at(1),
        '12345',
      );

      await tester.tap(find.text('Reserve'));
      await tester.pumpAndSettle();

      expect(
        find.text('Use 10 or 11 digits, numbers only'),
        findsOneWidget,
      );
    });

    testWidgets('Displays room selection and guest controls',
        (tester) async {
      await tester.pumpWidget(createTestApp());

      expect(find.byType(Slider), findsOneWidget);

      expect(
        find.byWidgetPredicate(
          (widget) => widget is SegmentedButton<RoomPreference>,
        ),
        findsOneWidget,
      );

      expect(find.byType(SwitchListTile), findsOneWidget);
      expect(find.byType(CheckboxListTile), findsOneWidget);
    });
  });
}
