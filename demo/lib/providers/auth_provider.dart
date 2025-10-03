import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/token_storage.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  String? _token;

  User? get user => _user;
  String? get token => _token;
  bool get isAuthenticated => _token != null;

  Future<bool> login(String email, String password) async {
    try {
      final response = await ApiService.post('auth/login', {
        'email': email,
        'password': password,
      });

      if (response.containsKey('accessToken')) {
        _token = response['accessToken'];
        _user = User.fromJson(response['user']);
        
        await TokenStorage.saveToken(_token!);
        notifyListeners();
        return true;
      }
      print('Login Failed: ${response['message']}');
      return false;
    } catch (e) {
      print('Network Error during login: $e');
      return false;
    }
  }
  
  Future<Map<String, dynamic>> register(String name, String email, String password) async {
    try {
      final response = await ApiService.post('auth/register', {
        'name': name,
        'email': email,
        'password': password,
      });

      print('Server Response: $response');
      return response;
    } catch (e) {
      // **This is the key change**
      // This will now print the specific network error to your console.
      print('Network Error during registration: $e'); 
      return {'message': 'A network error occurred. Please check your connection.'};
    }
  }

  Future<void> logout() async {
    _token = null;
    _user = null;
    await TokenStorage.deleteToken();
    notifyListeners();
  }

  Future<bool> tryAutoLogin() async {
    final token = await TokenStorage.getToken();
    if (token == null) {
      return false;
    }

    _token = token;
    notifyListeners();
    return true;
  }
}

