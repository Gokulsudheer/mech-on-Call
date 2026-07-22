import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../Core/theme/app_radius.dart';

class HomeMapWidget extends StatelessWidget {
  const HomeMapWidget({super.key});

  static const _initialPosition = CameraPosition(
    target: LatLng(10.5276, 76.2144),
    zoom: 14,
  );

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.lg),
        child: const SizedBox(
        height: 180,
        width: double.infinity,
        child: GoogleMap(
          initialCameraPosition: _initialPosition,
          myLocationButtonEnabled: false,
          myLocationEnabled: false,
          compassEnabled: false,
          trafficEnabled: false,
          buildingsEnabled: false,
          zoomControlsEnabled: true,
          mapToolbarEnabled: false,
          minMaxZoomPreference: MinMaxZoomPreference(12, 18),
        ),
      ),
    );
  }
}
