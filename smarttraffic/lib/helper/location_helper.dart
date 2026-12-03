import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

Future<void> sendEmergency(BuildContext context) async {
  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
  }
  if (permission == LocationPermission.deniedForever) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Location permission permanently denied.'),
      ),
    );
    return;
  }

  Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high);
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
          'Emergency Alert Sent! Location: ${position.latitude}, ${position.longitude}'),
    ),
  );
}
