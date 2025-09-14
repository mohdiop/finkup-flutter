import 'package:finkup_flutter/model/enum/enums.dart';

class UserResponse {
  final int id;
  final String email;
  final String firstName;
  final String lastName;
  final DateTime createdAt;
  final List<Role> roles;

  UserResponse({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.createdAt,
    required this.roles,
  });

  factory UserResponse.fromJson(Map<String, dynamic> jsonBody) {
    return UserResponse(
      id: jsonBody['id'] as int,
      email: jsonBody['email'],
      firstName: jsonBody['firstName'],
      lastName: jsonBody['lastName'],
      createdAt: DateTime.parse(jsonBody['createdAt'].toString()),
      roles: (jsonBody['roles'] as List)
          .map((roleString) => _roleFromString(roleString))
          .toList(),
    );
  }

  static Role _roleFromString(String role) {
    switch (role) {
      case 'ROLE_USER':
        return Role.roleUser;
      case 'ROLE_ADMIN':
        return Role.roleAdmin;
      default:
        throw Exception("Rôle inconnu: $role");
    }
  }
}
