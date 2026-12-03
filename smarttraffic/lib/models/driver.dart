class Driver {
  final String id;
  final String name;
  final String vehicleNumber;
  final String phone;

  Driver({
    required this.id,
    required this.name,
    required this.vehicleNumber,
    required this.phone,
  });

  factory Driver.fromJson(Map<String, dynamic> json) {
    return Driver(
      id: json['id'],
      name: json['name'],
      vehicleNumber: json['vehicleNumber'],
      phone: json['phone'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'vehicleNumber': vehicleNumber,
      'phone': phone,
    };
  }
}
