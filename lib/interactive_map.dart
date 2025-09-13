import 'package:flutter/material.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

final CameraOptions camera = CameraOptions(
  center: Point(coordinates: Position(88.5, 27.5)), // center on Sikkim
  zoom: 8.5,
);

/// Class-based click listener for annotations
class MonasteryClickListener extends OnPointAnnotationClickListener {
  final BuildContext context;
  MonasteryClickListener(this.context);

  @override
  bool onPointAnnotationClick(PointAnnotation annotation) {
    final name = annotation.textField ?? 'Monastery';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('📍 $name')),
    );
    return true; // event consumed
  }
}

class InteractiveMap extends StatefulWidget {
  const InteractiveMap({super.key});
  @override
  State<InteractiveMap> createState() => _InteractiveMapState();
}

class _InteractiveMapState extends State<InteractiveMap> {
  MapboxMap? _mapboxMap;
  PointAnnotationManager? _annotationManager;

  final List<Map<String, dynamic>> monasteries = [
    {"name": "Rumtek Monastery", "lng": 88.6130, "lat": 27.3172},
    {"name": "Pemayangtse Monastery", "lng": 88.2575, "lat": 27.2817},
    {"name": "Enchey Monastery", "lng": 88.6132, "lat": 27.3381},
    {"name": "Lingdum (Ranka) Monastery", "lng": 88.6850, "lat": 27.3415},
    {"name": "Dubdi Monastery", "lng": 88.2103, "lat": 27.3132},
    {"name": "Tashiding Monastery", "lng": 88.2837, "lat": 27.2835},
    {"name": "Sanga Choeling Monastery", "lng": 88.2416, "lat": 27.3027},
    {"name": "Phodong Monastery", "lng": 88.5894, "lat": 27.4775},
    {"name": "Phensang Monastery", "lng": 88.5935, "lat": 27.4540},
    {"name": "Labrang Monastery", "lng": 88.5950, "lat": 27.4660},
    {"name": "Lachen Monastery", "lng": 88.5570, "lat": 27.7170},
    {"name": "Ralang Monastery", "lng": 88.3308, "lat": 27.2607},
    {"name": "Bon Monastery", "lng": 88.5152, "lat": 27.3972},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Interactive Map')),
      body: MapWidget(
        cameraOptions: camera,
        onMapCreated: (mapboxMap) async {
          _mapboxMap = mapboxMap;

          // ✅ Fix: use southwest & northeast params
          await mapboxMap.setBounds(
            CameraBoundsOptions(
              bounds: CoordinateBounds(
                southwest: Point(coordinates: Position(88.0, 27.0)), // SW corner
                northeast: Point(coordinates: Position(89.0, 28.2)), // NE corner
                infiniteBounds: false,
              ),
              minZoom: 7,
              maxZoom: 14,
            ),
          );

          _annotationManager =
          await mapboxMap.annotations.createPointAnnotationManager();

          // Add all monastery markers
          for (var m in monasteries) {
            final point = Point(coordinates: Position(m['lng'], m['lat']));
            await _annotationManager!.create(PointAnnotationOptions(
              geometry: point,
              iconImage: "marker-15", // built-in sprite
              iconSize: 1.4,
              textField: m['name'],
              textOffset: [0, 2],
              textSize: 12.0,
              textColor: Colors.black.value,
            ));
          }

          // Attach click listener
          _annotationManager!.addOnPointAnnotationClickListener(
            MonasteryClickListener(context),
          );
        },
      ),
    );
  }
}
