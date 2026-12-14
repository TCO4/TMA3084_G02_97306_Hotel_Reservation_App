
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/main.dart';

void main() {
  testWidgets('Hotel Reservation App loads successfully', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const HotelReservationApp(testMode: true),
    );

    expect(find.byType(HotelReservationApp), findsOneWidget);
    expect(find.text('Welcome to Your Stay'), findsOneWidget);
  });
}
