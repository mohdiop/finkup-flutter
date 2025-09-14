import 'dart:convert';
import 'package:finkup_flutter/model/request/update_user_request.dart';
import 'package:finkup_flutter/model/response/user_response.dart';
import 'package:finkup_flutter/service/authentication_service.dart';
import 'package:http/http.dart' as http;
import 'package:finkup_flutter/constant.dart';

class UserService {
  final AuthenticationService _authenticationService = AuthenticationService();

  Future<UserResponse?> me() async {
    final url = Uri.parse("$baseUrl/v1/users/me");
    final response = await _authenticationService.sendAuthorizedRequest(
      (token) => http.get(url, headers: _headers(token: token)),
    );

    if (response.statusCode == 200) {
      return UserResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(response.body);
    }
  }

  Future<UserResponse?> updateUser({
    required UpdateUserRequest updateUserRequest,
  }) async {
    final url = Uri.parse("$baseUrl/v1/users");
    final response = await _authenticationService.sendAuthorizedRequest(
      (token) => http.patch(
        url,
        headers: _headers(token: token),
        body: jsonEncode({
          'email': updateUserRequest.email,
          'password': updateUserRequest.password,
          'firstName': updateUserRequest.firstName,
          'lastName': updateUserRequest.lastName,
        }),
      ),
    );

    if (response.statusCode == 200) {
      return UserResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(response.body);
    }
  }

  Future<void> deleteUser() async {
    final url = Uri.parse("$baseUrl/v1/users");
    final response = await _authenticationService.sendAuthorizedRequest(
      (token) => http.delete(url, headers: _headers(token: token)),
    );

    if (response.statusCode != 204) {
      throw Exception(response.body);
    }

    await _authenticationService.logout();
  }

  Future<List<UserResponse>?> getAllUsers() async {
    final url = Uri.parse("$baseUrl/v1/admin/users");
    final response = await _authenticationService.sendAuthorizedRequest(
      (token) => http.get(url, headers: _headers(token: token)),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((userJson) => UserResponse.fromJson(userJson)).toList();
    } else {
      throw Exception(response.body);
    }
  }

  Map<String, String> _headers({required String token}) => {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer $token',
  };
}
