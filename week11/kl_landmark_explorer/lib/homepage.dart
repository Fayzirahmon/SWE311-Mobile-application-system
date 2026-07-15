import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:kl_landmark_explorer/zoombuttons_plugin.dart'; // Adjust path if needed

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final MapController _mapController = MapController();

  static const LatLng _klCenter = LatLng(3.153, 101.703);

  static const LatLng _twinTowers = LatLng(3.1579, 101.7116);
  static const LatLng _klTower = LatLng(3.1528, 101.7039);
  static const LatLng _merdeka = LatLng(3.1487, 101.6935);
  static const LatLng _merdeka118 = LatLng(3.141668, 101.700689);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        title: const Text(
          'KL Landmark Explorer',
          style: TextStyle(fontSize: 20),
        ),
      ),
      body: _buildMap(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        onPressed: () {
          _mapController.move(_klCenter, 14);
        },
        child: const Icon(Icons.my_location, color: Colors.white),
      ),
    );
  }

  // _buildMap() is defined in the next part
  Widget _buildMap() {
    return FlutterMap(
      mapController: _mapController,
      options: const MapOptions(
        initialCenter: _klCenter,
        initialZoom: 14,
        minZoom: 4,
        maxZoom: 19,
        interactionOptions: InteractionOptions(
          flags: InteractiveFlag.all & ~InteractiveFlag.doubleTapZoom,
        ),
      ),
      children: [
        // THIS TILELAYER RENDERS OPENSTREETMAP ONTO THE SCREEN
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.kl_landmark_explorer',
        ),

        MarkerLayer(
          markers: [
            _landmarkMarker(_twinTowers, 'Petronas Twin Towers', Colors.red),
            _landmarkMarker(_klTower, 'KL Tower', Colors.blue),
            _landmarkMarker(_merdeka, 'Merdeka Square', Colors.green),
            _landmarkMarker(_merdeka118, 'Merdeka 118', Colors.purple),
          ],
        ),

        // 2. Add the Zoom Buttons overlay at the bottom-left
        Align(
          alignment: Alignment.bottomLeft,
          child: Padding(
            padding: const EdgeInsets.all(
              16.0,
            ), // Adds a clean margin from the edges
            child: FlutterMapZoomButtons(
              minZoom: 4,
              maxZoom: 19,
              mini: true, // Optional: makes buttons smaller/compact
              padding: 5,
              alignment: Alignment.bottomLeft,
              mapController:
                  _mapController, // Links buttons to control this map
            ),
          ),
        ),
      ],
    );
  }

  Marker _landmarkMarker(LatLng point, String name, Color color) {
    return Marker(
      point: point,
      width: 80,
      height: 60,
      alignment: Alignment.topCenter,
      child: GestureDetector(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              // content: Text(name), duration: const Duration(seconds: 2)
              content: Text('$name (${point.latitude}, ${point.longitude})'),
              duration: const Duration(seconds: 2),
            ),
          );
        },
        child: Icon(Icons.star, size: 50, color: color),
      ),
    );
  }
}
