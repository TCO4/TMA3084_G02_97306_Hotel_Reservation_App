import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/booking_form_page.dart';
import 'package:hotel_reservation_app/room_type.dart';

void main() {
  group('Booking Form Widget Tests', () {
    Future<void> buildBookingForm(WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: BookingFormPage(testMode: true)),
      );
      await tester.pumpAndSettle();
    }

    Future<void> tapReserve(WidgetTester tester) async {
      final reserveButton = find.text('Reserve');
      await tester.ensureVisible(reserveButton);
      await tester.pumpAndSettle();
      await tester.tap(reserveButton);
      await tester.pumpAndSettle();
    }

    testWidgets('AC1 - Displays all booking form fields', (tester) async {
      await buildBookingForm(tester);
      expect(find.text('Guest name'), findsOneWidget);
      expect(find.text('Phone number'), findsOneWidget);
      expect(find.text('Choose check-in date'), findsOneWidget);
      expect(find.text('Reserve'), findsOneWidget);
    });

    testWidgets('AC1 - Shows validation errors when form is empty', (tester) async {
      await buildBookingForm(tester);
      await tapReserve(tester);
      expect(find.text('Please enter your name'), findsOneWidget);
      expect(find.text('Please enter your phone number'), findsOneWidget);
      expect(find.text('Choose a check-in date'), findsOneWidget);
      expect(find.text('Please accept the hotel policy'), findsOneWidget);
    });

    testWidgets('AC3 - Rejects a name shorter than 3 characters', (tester) async {
      await buildBookingForm(tester);
      final nameField = find.byType(TextFormField).at(0);
      await tester.ensureVisible(nameField);
      await tester.enterText(nameField, 'AB');
      await tester.pumpAndSettle();
      await tapReserve(tester);
      expect(find.text('Name must have at least 3 characters'), findsOneWidget);
    });

    testWidgets('AC2 - Rejects an invalid phone number', (tester) async {
      await buildBookingForm(tester);
      final phoneField = find.byType(TextFormField).at(1);
      await tester.ensureVisible(phoneField);
      await tester.enterText(phoneField, '12345');
      await tester.pumpAndSettle();
      await tapReserve(tester);
      expect(find.text('Use 10 or 11 digits, numbers only'), findsOneWidget);
    });

    testWidgets('Displays room selection and guest controls', (tester) async {
      await buildBookingForm(tester);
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

    testWidgets('AC4 - Opens room list after valid submission', (tester) async {
      await buildBookingForm(tester);
      final nameField = find.byType(TextFormField).at(0);
      await tester.ensureVisible(nameField);
      await tester.enterText(nameField, 'Bruce');
      await tester.pumpAndSettle();

      final phoneField = find.byType(TextFormField).at(1);
      await tester.ensureVisible(phoneField);
      await tester.enterText(phoneField, '0123456789');
      await tester.pumpAndSettle();

      final dateButton = find.text('Choose check-in date');
      await tester.ensureVisible(dateButton);
      await tester.pumpAndSettle();
      await tester.tap(dateButton);
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      final policyCheckbox = find.byType(CheckboxListTile);
      await tester.ensureVisible(policyCheckbox);
      await tester.pumpAndSettle();
      await tester.tap(policyCheckbox);
      await tester.pumpAndSettle();

      await tapReserve(tester);
      expect(find.text('Choose Your Room'), findsOneWidget);
      expect(find.text('2 guests'), findsOneWidget);
    });

    testWidgets('AC5 - Clears name error after correcting input', (tester) async {
      await buildBookingForm(tester);
      await tapReserve(tester);
      expect(find.text('Please enter your name'), findsOneWidget);

      final nameField = find.byType(TextFormField).at(0);
      await tester.ensureVisible(nameField);
      await tester.enterText(nameField, 'Bruce');
      await tester.pumpAndSettle();
      expect(find.text('Please enter your name'), findsNothing);
    });
  });
}
