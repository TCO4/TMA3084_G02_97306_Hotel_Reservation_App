
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/stores.dart';

void main() {
  group('findStore', () {
    test('returns the correct store when ID exists', () {
      final store = findStore('s1');

      expect(store, isNotNull);
      expect(store!.name, 'Campus Mart');
      expect(store.id, 's1');
    });

    test('returns null when ID does not exist', () {
      final store = findStore('unknown');

      expect(store, isNull);
    });
  });
}
