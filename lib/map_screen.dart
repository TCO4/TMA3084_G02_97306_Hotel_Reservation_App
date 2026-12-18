
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import 'stores.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({
    super.key,
    this.requestLocation = true,
    this.loadMapTiles = true,
  });

  final bool requestLocation;
  final bool loadMapTiles;

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();

  Store? _selected;
  LatLng? _userLocation;

  bool _locationLoading = false;
  String? _locationMessage;

  static const LatLng _initialLocation = LatLng(
    1.46520,
    110.42762,
  );
  static const String _locationPermissionMessage =
      'Location permission is disabled. '
      'Enable it in your device settings to use your current location.';

  @override
  void initState() {
    super.initState();

    if (widget.requestLocation) {
      _requestLocation();
    }
  }

  Future<void> _requestLocation() async {
    setState(() {
      _locationLoading = true;
      _locationMessage = null;
    });

    try {
      final serviceEnabled =
          await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        throw Exception(
          'Please enable your device location service.',
        );
      }

      var permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        throw Exception(_locationPermissionMessage);
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception(_locationPermissionMessage);
      }

      final position = await Geolocator.getCurrentPosition();

      if (!mounted) return;

      final location = LatLng(
        position.latitude,
        position.longitude,
      );

      setState(() {
        _userLocation = location;
      });

      _mapController.move(location, 15);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _locationMessage =
            e.toString().replaceFirst('Exception: ', '');
      });
    } finally {
      if (mounted) {
        setState(() {
          _locationLoading = false;
        });
      }
    }
  }

  void _selectStore(Store store) {
    setState(() {
      _selected = store;
    });

    _mapController.move(store.position, 16);
  }

  List<Marker> _buildMarkers() {
    final markers = <Marker>[];

    for (final store in stores) {
      markers.add(
        Marker(
          point: store.position,
          width: 120,
          height: 65,
          child: GestureDetector(
            onTap: () => _selectStore(store),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.location_on,
                  color: Colors.red,
                  size: 38,
                ),
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(5),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 3,
                        ),
                      ],
                    ),
                    child: Text(
                      store.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (_userLocation != null) {
      markers.add(
        Marker(
          point: _userLocation!,
          width: 45,
          height: 45,
          child: const Icon(
            Icons.my_location,
            color: Colors.blue,
            size: 32,
          ),
        ),
      );
    }

    return markers;
  }

  Widget _buildStoreList() {
    return Container(
      height: 220,
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _selected == null
                ? 'Tap a store'
                : 'Selected: ${_selected!.name}',
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              itemCount: stores.length,
              itemBuilder: (context, index) {
                final store = stores[index];
                final isSelected = _selected?.id == store.id;

                return Material(
                  color: Colors.white,
                  child: ListTile(
                    dense: true,
                    leading: Icon(
                      Icons.store,
                      color: isSelected
                          ? Colors.teal
                          : Colors.blueGrey,
                    ),
                    title: Text(store.name),
                    trailing: isSelected
                        ? const Icon(
                            Icons.check_circle,
                            color: Colors.teal,
                          )
                        : const Icon(Icons.chevron_right),
                    selected: isSelected,
                    onTap: () => _selectStore(store),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Store Finder'),
        actions: [
          IconButton(
            tooltip: 'My Location',
            onPressed: _locationLoading ? null : _requestLocation,
            icon: const Icon(Icons.my_location),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                FlutterMap(
                  mapController: _mapController,
                  options: const MapOptions(
                    initialCenter: _initialLocation,
                    initialZoom: 15,
                    minZoom: 3,
                    maxZoom: 18,
                  ),
                  children: [
                    if (widget.loadMapTiles)
                      TileLayer(
                        urlTemplate:
                            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        userAgentPackageName:
                            'com.example.hotel_reservation_app',
                      )
                    else
                      const ColoredBox(
                        color: Color(0xFFE8E8E8),
                      ),
                    MarkerLayer(
                      markers: _buildMarkers(),
                    ),
                  ],
                ),
                if (_locationLoading)
                  const Positioned(
                    top: 12,
                    left: 12,
                    child: Card(
                      child: Padding(
                        padding: EdgeInsets.all(10),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            ),
                            SizedBox(width: 10),
                            Text('Getting your location...'),
                          ],
                        ),
                      ),
                    ),
                  ),
                if (_locationMessage != null)
                  Positioned(
                    top: 12,
                    left: 12,
                    right: 12,
                    child: Card(
                      color: Colors.orange.shade50,
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Text(
                          _locationMessage!,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          _buildStoreList(),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 5),
            child: Text(
              '© OpenStreetMap contributors',
              style: TextStyle(fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }
}
