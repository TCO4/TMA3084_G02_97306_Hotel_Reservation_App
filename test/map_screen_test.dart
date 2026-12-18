import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geolocator_platform_interface/geolocator_platform_interface.dart';
import 'package:hotel_reservation_app/map_screen.dart';

void main() {
  testWidgets(
    'shows denied message and keeps store selection usable',
    (tester) async {
      final previousPlatform = GeolocatorPlatform.instance;
      GeolocatorPlatform.instance = _DeniedLocationGeolocator();
      addTearDown(() {
        GeolocatorPlatform.instance = previousPlatform;
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: MapScreen(
            requestLocation: true,
            loadMapTiles: false,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text(
          'Location permission is disabled. '
          'Enable it in your device settings to use your current location.',
        ),
        findsOneWidget,
      );
      expect(find.text('Campus Mart'), findsOneWidget);

      await tester.tap(find.text('Campus Mart').last);
      await tester.pump();

      expect(find.text('Selected: Campus Mart'), findsOneWidget);
    },
  );
}

class _DeniedLocationGeolocator extends GeolocatorPlatform {
  @override
  Future<bool> isLocationServiceEnabled() async => true;

  @override
  Future<LocationPermission> checkPermission() async =>
      LocationPermission.denied;

  @override
  Future<LocationPermission> requestPermission() async =>
      LocationPermission.denied;
}
