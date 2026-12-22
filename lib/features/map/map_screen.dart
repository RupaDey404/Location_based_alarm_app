import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

/// Phase 0: show a Google Map and let the user tap to drop a destination pin
/// with a radius circle. Saving alarms and tracking come in later phases.
class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  static const _dhaka = LatLng(23.8103, 90.4125);
  static const _defaultRadius = 500.0;

  LatLng? _picked;

  @override
  Widget build(BuildContext context) {
    final picked = _picked;
    return Scaffold(
      appBar: AppBar(title: const Text('Location Alarm')),
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(target: _dhaka, zoom: 12),
        onTap: (pos) => setState(() => _picked = pos),
        markers: {
          if (picked != null)
            Marker(markerId: const MarkerId('destination'), position: picked),
        },
        circles: {
          if (picked != null)
            Circle(
              circleId: const CircleId('radius'),
              center: picked,
              radius: _defaultRadius,
              strokeWidth: 2,
              strokeColor: Colors.red,
              fillColor: Colors.red.withValues(alpha: 0.15),
            ),
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            picked == null
                ? 'Map e tap kore destination select korun'
                : 'Destination: ${picked.latitude.toStringAsFixed(5)}, '
                    '${picked.longitude.toStringAsFixed(5)} '
                    '(radius ${_defaultRadius.toInt()} m)',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
