import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

class FlutterMapZoomButtons extends StatelessWidget {
  final double minZoom;
  final double maxZoom;
  final bool mini;
  final double padding;
  final Alignment alignment;
  final MapController mapController;

  const FlutterMapZoomButtons({
    super.key,
    this.minZoom = 1,
    this.maxZoom = 18,
    this.mini = true,
    this.padding = 2.0,
    this.alignment = Alignment.topRight,
    required this.mapController,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.all(padding),
            child: FloatingActionButton(
              heroTag: 'zoomInButton',
              mini: mini,
              backgroundColor: Colors.indigo,
              onPressed: () {
                final currentZoom = mapController.camera.zoom;
                if (currentZoom < maxZoom) {
                  mapController.move(
                    mapController.camera.center,
                    currentZoom + 1,
                  );
                }
              },
              child: const Icon(Icons.zoom_in, color: Colors.white),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(padding),
            child: FloatingActionButton(
              heroTag: 'zoomOutButton',
              mini: mini,
              backgroundColor: Colors.indigo,
              onPressed: () {
                final currentZoom = mapController.camera.zoom;
                if (currentZoom > minZoom) {
                  mapController.move(
                    mapController.camera.center,
                    currentZoom - 1,
                  );
                }
              },
              child: const Icon(Icons.zoom_out, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
