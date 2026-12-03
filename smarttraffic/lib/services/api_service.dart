import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:5000'; // Android emulator
  // Use your machine IP for real device

  // Send emergency alert
  static Future<Map<String, dynamic>> sendAlert(String driver, double lat, double lon) async {
    final response = await http.post(
      Uri.parse('$baseUrl/alert/send'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'driver': driver, 'lat': lat, 'lon': lon}),
    );

    return jsonDecode(response.body);
  }
}
