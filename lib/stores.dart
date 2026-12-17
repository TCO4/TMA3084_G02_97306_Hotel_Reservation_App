
import 'package:latlong2/latlong.dart';

class Store {
  const Store(this.id, this.name, this.position);

  final String id;
  final String name;
  final LatLng position;
}

const stores = [
  Store(
    's1',
    'Campus Mart',
    LatLng(1.46520, 110.42762),
  ),
  Store(
    's2',
    'Book Corner',
    LatLng(1.46780, 110.43010),
  ),
  Store(
    's3',
    'Coffee Stop',
    LatLng(1.46310, 110.42540),
  ),
];

Store? findStore(String id) {
  for (final store in stores) {
    if (store.id == id) {
      return store;
    }
  }

  return null;
}
