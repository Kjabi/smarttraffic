import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../utils/constants.dart';

class ProfileScreen extends StatelessWidget {
  final String driverName;
  final String vehicleNumber;
  final String driverId;
  final String phone;
  final String city;
  final String profileImageUrl;

  ProfileScreen({
    this.driverName = "Rajesh Kumar",
    this.vehicleNumber = "TN09 AB 1122",
    this.driverId = "D001",
    this.phone = "9876543210",
    this.city = "Chennai",
    this.profileImageUrl = "https://via.placeholder.com/150",
  });

  Widget buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Text("$label: ",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                  fontSize: 16)),
          Expanded(
              child: Text(value,
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
                  overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double profileSize = 100;

    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        centerTitle: true,
        backgroundColor: AppColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Profile picture
            CircleAvatar(
              radius: profileSize / 2,
              backgroundImage: NetworkImage(profileImageUrl),
              backgroundColor: AppColors.cardBackground,
            ),
            SizedBox(height: 16),
            Text(driverName,
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary)),
            SizedBox(height: 8),
            Text(vehicleNumber,
                style: TextStyle(fontSize: 16, color: AppColors.textSecondary)),
            SizedBox(height: 24),

            // Info cards
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    buildInfoRow("Driver ID", driverId),
                    buildInfoRow("Phone", phone),
                    buildInfoRow("City", city),
                  ],
                ),
              ),
            ),

            SizedBox(height: 32),

            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    // TODO: Navigate to edit profile
                  },
                  icon: Icon(Icons.edit),
                  label: Text("Edit Profile"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: ContrastHelper.getTextColor(AppColors.primary),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    // TODO: Logout
                    Navigator.popUntil(context, ModalRoute.withName('/'));
                  },
                  icon: Icon(Icons.logout),
                  label: Text("Logout"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
