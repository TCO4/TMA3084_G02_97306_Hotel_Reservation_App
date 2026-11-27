
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/booking_form_page.dart';
import 'package:hotel_reservation_app/room_type.dart';

void main() {
  group('Booking Form Widget Tests', () {
    Future<void> buildBookingForm(
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: BookingFormPage(),
        ),
      );

      await tester.pumpAndSettle();
    }

    Future<void> tapReserve(
      WidgetTester tester,
    ) async {
      final reserveButton = find.text('Reserve');

      await tester.ensureVisible(reserveButton);
      await tester.pumpAndSettle();

      await tester.tap(reserveButton);
      await tester.pumpAndSettle();
    }

    // AC1: Display all booking form fields.
    testWidgets(
      'AC1 - Displays all booking form fields',
      (tester) async {
        await buildBookingForm(tester);

        expect(find.text('Guest name'), findsOneWidget);
        expect(find.text('Phone number'), findsOneWidget);
        expect(
          find.text('Choose check-in date'),
          findsOneWidget,
        );
        expect(find.text('Reserve'), findsOneWidget);
      },
    );

    // AC1: Display validation errors for an empty form.
    testWidgets(
      'AC1 - Shows validation errors when form is empty',
      (tester) async {
        await buildBookingForm(tester);

        await tapReserve(tester);

        expect(
          find.text('Please enter your name'),
          findsOneWidget,
        );
        expect(
          find.text('Please enter your phone number'),
          findsOneWidget,
        );
        expect(
          find.text('Choose a check-in date'),
          findsOneWidget,
        );
        expect(
          find.text('Please accept the hotel policy'),
          findsOneWidget,
        );
      },
    );

    // AC3: Reject a name shorter than 3 characters.
    testWidgets(
      'AC3 - Rejects a name shorter than 3 characters',
      (tester) async {
        await buildBookingForm(tester);

        final nameField = find.byType(TextFormField).at(0);

        await tester.ensureVisible(nameField);
        await tester.enterText(nameField, 'AB');
        await tester.pumpAndSettle();

        await tapReserve(tester);

        expect(
          find.text(
            'Name must have at least 3 characters',
          ),
          findsOneWidget,
        );
      },
    );

    // AC2: Reject an invalid phone number.
    testWidgets(
      'AC2 - Rejects an invalid phone number',
      (tester) async {
        await buildBookingForm(tester);

        final phoneField = find.byType(TextFormField).at(1);

        await tester.ensureVisible(phoneField);
        await tester.enterText(phoneField, '12345');
        await tester.pumpAndSettle();

        await tapReserve(tester);

        expect(
          find.text(
            'Use 10 or 11 digits, numbers only',
          ),
          findsOneWidget,
        );
      },
    );

    // Check room selection and guest controls.
    testWidgets(
      'Displays room selection and guest controls',
      (tester) async {
        await buildBookingForm(tester);

        expect(find.byType(Slider), findsOneWidget);

        expect(
          find.byWidgetPredicate(
            (widget) =>
                widget is SegmentedButton<RoomPreference>,
          ),
          findsOneWidget,
        );

        expect(
          find.byType(SwitchListTile),
          findsOneWidget,
        );

        expect(
          find.byType(CheckboxListTile),
          findsOneWidget,
        );
      },
    );

    // AC4: Valid submission opens the room list.
    testWidgets(
      'AC4 - Opens room list after valid submission',
      (tester) async {
        await buildBookingForm(tester);

        // Enter guest name.
        final nameField = find.byType(TextFormField).at(0);

        await tester.ensureVisible(nameField);
        await tester.enterText(nameField, 'Bruce');
        await tester.pumpAndSettle();

        // Enter valid phone number.
        final phoneField = find.byType(TextFormField).at(1);

        await tester.ensureVisible(phoneField);
        await tester.enterText(
          phoneField,
          '0123456789',
        );
        await tester.pumpAndSettle();

        // Select check-in date.
        final dateButton = find.text(
          'Choose check-in date',
        );

        await tester.ensureVisible(dateButton);
        await tester.pumpAndSettle();

        await tester.tap(dateButton);
        await tester.pumpAndSettle();

        // Confirm the default date (today).
        await tester.tap(find.text('OK'));
        await tester.pumpAndSettle();

        // Accept hotel policy.
        final policyCheckbox =
            find.byType(CheckboxListTile);

        await tester.ensureVisible(policyCheckbox);
        await tester.pumpAndSettle();

        await tester.tap(policyCheckbox);
        await tester.pumpAndSettle();

        // Submit booking.
        await tapReserve(tester);

        // Verify navigation to room list.
        expect(
          find.text('Choose Your Room'),
          findsOneWidget,
        );

        expect(
          find.text('2 guests'),
          findsOneWidget,
        );
      },
    );

    // AC5: Name error disappears after correction.
    testWidgets(
      'AC5 - Clears name error after correcting input',
      (tester) async {
        await buildBookingForm(tester);

        // Submit empty form to trigger validation.
        await tapReserve(tester);

        expect(
          find.text('Please enter your name'),
          findsOneWidget,
        );

        // Correct the name.
        final nameField = find.byType(TextFormField).at(0);

        await tester.ensureVisible(nameField);
        await tester.enterText(nameField, 'Bruce');
        await tester.pumpAndSettle();

        // Verify the name error disappears.
        expect(
          find.text('Please enter your name'),
          findsNothing,
        );
      },
    );
  });
}
