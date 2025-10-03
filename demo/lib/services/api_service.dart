// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'token_storage.dart';

// class ApiService {
//   // IMPORTANT: Change this URL to match your backend server.
//   // Use http://10.0.2.2:3000 for the standard Android Emulator.
//   // For a physical device, use your computer's local IP address (e.g., http://192.168.1.5:3000).
//   static const String _baseUrl = 'http://192.168.82.229:3000/api';

//   /// A private helper method to construct the headers for an API request.
//   /// It automatically includes the user's authentication token if it exists.
//   static Future<Map<String, String>> _getHeaders() async {
//     final token = await TokenStorage.getToken();
//     if (token != null) {
//       return {
//         'Content-Type': 'application/json; charset=UTF-8',
//         'Authorization': 'Bearer $token',
//       };
//     } else {
//       return {
//         'Content-Type': 'application/json; charset=UTF-8',
//       };
//     }
//   }

//   /// Performs a POST request to the specified [endpoint] with the given [data].
//   static Future<Map<String, dynamic>> post(String endpoint, Map<String, dynamic> data) async {
//     final url = Uri.parse('$_baseUrl/$endpoint');
//     final headers = await _getHeaders();
//     final response = await http.post(url, headers: headers, body: jsonEncode(data));
    
//     // Basic error handling
//     if (response.statusCode >= 400) {
//       print('API POST Error to $endpoint: ${response.statusCode} ${response.body}');
//       throw Exception('Failed to POST data to $endpoint');
//     }
//     return jsonDecode(response.body);
//   }

//   /// Performs a GET request to the specified [endpoint].
//   static Future<Map<String, dynamic>> get(String endpoint) async {
//     final url = Uri.parse('$_baseUrl/$endpoint');
//     final headers = await _getHeaders();
//     final response = await http.get(url, headers: headers);

//     // Basic error handling
//     if (response.statusCode >= 400) {
//       print('API GET Error from $endpoint: ${response.statusCode} ${response.body}');
//       throw Exception('Failed to GET data from $endpoint');
//     }
//     return jsonDecode(response.body);
//   }
// }


import 'dart:convert';
import 'package:http/http.dart' as http;
import 'token_storage.dart';

class ApiService {
  static const String _baseUrl = 'http://192.168.82.229:3000/api'; 
  // 🔥 Change to your backend IP/port

  static Future<Map<String, String>> _getHeaders() async {
    final token = await TokenStorage.getToken();
    return {
      'Content-Type': 'application/json; charset=UTF-8',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  /// Generic POST
  static Future<dynamic> post(String endpoint, Map<String, dynamic> data) async {
    final url = Uri.parse('$_baseUrl/$endpoint');
    final headers = await _getHeaders();
    final response = await http.post(url, headers: headers, body: jsonEncode(data));

    if (response.statusCode >= 400) {
      throw Exception('POST $endpoint failed: ${response.statusCode} ${response.body}');
    }

    return jsonDecode(response.body);
  }

  /// Generic GET
  static Future<dynamic> get(String endpoint) async {
    final url = Uri.parse('$_baseUrl/$endpoint');
    final headers = await _getHeaders();
    final response = await http.get(url, headers: headers);

    if (response.statusCode >= 400) {
      throw Exception('GET $endpoint failed: ${response.statusCode} ${response.body}');
    }

    return jsonDecode(response.body);
  }
}
