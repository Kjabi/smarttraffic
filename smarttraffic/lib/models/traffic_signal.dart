class TrafficSignal {
  final String id;
  final String location;
  final String status; 
  final DateTime lastUpdated;

  TrafficSignal({
    required this.id,
    required this.location,
    required this.status,
    required this.lastUpdated,
  });

  factory TrafficSignal.fromJson(Map<String, dynamic> json) {
    return TrafficSignal(
      id: json['id'],
      location: json['location'],
      status: json['status'],
      lastUpdated: DateTime.parse(json['lastUpdated']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'location': location,
      'status': status,
      'lastUpdated': lastUpdated.toIso8601String(),
    };
  }
}
