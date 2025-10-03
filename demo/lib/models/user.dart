/// A data model class that represents a user object.
/// This class is used to parse and store user information received from the backend.
class User {
  final String id;
  final String name;
  final String email;
  final String? avatar; // The avatar URL can be null

  User({
    required this.id,
    required this.name,
    required this.email,
    this.avatar,
  });

  /// A factory constructor to create a [User] instance from a JSON map.
  /// This is used to parse the 'user' object from the login API response.
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      // Provide a default value for 'name' in case it's null in the response
      name: json['name'] ?? 'No Name',
      email: json['email'],
      avatar: json['avatar'],
    );
  }
}

