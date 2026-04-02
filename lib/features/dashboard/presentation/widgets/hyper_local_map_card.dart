import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../environment/domain/entities/environment_snapshot.dart';

class HyperLocalMapCard extends StatelessWidget {
  const HyperLocalMapCard({required this.snapshot, super.key});

  final EnvironmentSnapshot? snapshot;

  @override
  Widget build(BuildContext context) {
    if (snapshot == null) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Text(
            'Location snapshot will appear after the first successful environment sync.',
          ),
        ),
      );
    }

    final center = LatLng(snapshot!.latitude, snapshot!.longitude);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hyper-Local Conditions',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 180,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: GoogleMap(
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                  initialCameraPosition: CameraPosition(
                    target: center,
                    zoom: 13.5,
                  ),
                  markers: {
                    Marker(
                      markerId: const MarkerId('current-location'),
                      position: center,
                      infoWindow: InfoWindow(
                        title: 'AQI ${snapshot!.aqi}',
                        snippet:
                            'Humidity ${snapshot!.humidity.toStringAsFixed(0)}%',
                      ),
                    ),
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
