class Alert {
  final String id;
  final String type; // e.g., "Emergency", "Accident"
  final double latitude;
  final double longitude;
  final DateTime timestamp;

  Alert({
    required this.id,
    required this.type,
    required this.latitude,
    required this.longitude,
    required this.timestamp,
  });

  // Convert JSON to Alert object
  factory Alert.fromJson(Map<String, dynamic> json) {
    return Alert(
      id: json['id'],
      type: json['type'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }

  // Convert Alert object to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'latitude': latitude,
      'longitude': longitude,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
