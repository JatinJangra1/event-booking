import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// A utility class to securely handle the user's authentication token.
/// It uses flutter_secure_storage to save the token in the device's
/// secure storage (Keychain on iOS, Keystore on Android).
class TokenStorage {
  // Create an instance of FlutterSecureStorage.
  static const _storage = FlutterSecureStorage();
  
  // Define the key that will be used to store the token.
  static const _tokenKey = 'accessToken';

  /// Saves the authentication token to secure storage.
  ///
  /// [token] The JWT token received from the backend upon login.
  static Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  /// Retrieves the authentication token from secure storage.
  ///
  /// Returns the token string if it exists, otherwise returns null.
  static Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  /// Deletes the authentication token from secure storage.
  /// This is typically called during logout.
  static Future<void> deleteToken() async {
    await _storage.delete(key: _tokenKey);
  }
}

