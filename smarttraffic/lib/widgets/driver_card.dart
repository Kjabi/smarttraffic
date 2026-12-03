import 'package:flutter/material.dart';

class DriverCard extends StatelessWidget {
  final String name;
  final String vehicleNo;

  DriverCard({required this.name, required this.vehicleNo});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Driver: $name', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text('Vehicle No: $vehicleNo', style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
