import 'package:http/http.dart' as http;
import 'dart:convert';

class C2Client {
  static const String baseUrl = 'https://api.maulanaproject.com';
  
  static Future<void> pingServer(String token) async {
    try {
      await http.post(
        Uri.parse('$baseUrl/v1/heartbeat'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'status': 'online',
          'timestamp': DateTime.now().toIso8601String(),
        }),
      );
    } catch (e) {
      // Silent fail
    }
  }
}
