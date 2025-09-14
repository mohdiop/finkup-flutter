import 'dart:convert';
import 'package:finkup_flutter/constant.dart';
import 'package:finkup_flutter/model/request/create_fink_request.dart';
import 'package:finkup_flutter/model/request/update_fink_request.dart';
import 'package:finkup_flutter/model/response/fink_response.dart';
import 'package:finkup_flutter/model/response/userless_fink_response.dart';
import 'package:finkup_flutter/service/authentication_service.dart';
import 'package:http/http.dart' as http;

class FinkService {
  final AuthenticationService _authenticationService = AuthenticationService();

  Future<UserlessFinkResponse?> addFink({
    required CreateFinkRequest createFinkRequest,
  }) async {
    final url = Uri.parse("$baseUrl/v1/users/finks");
    final response = await _authenticationService.sendAuthorizedRequest(
      (token) => http.post(
        url,
        body: jsonEncode(createFinkRequest.toMap()),
        headers: _headers(token: token),
      ),
    );
    if (response.statusCode == 201) {
      return UserlessFinkResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(response.body);
    }
  }

  Future<UserlessFinkResponse?> addFinks({
    required List<CreateFinkRequest> createFinksRequest,
  }) async {
    final url = Uri.parse("$baseUrl/v1/users/finks/batch");
    final response = await _authenticationService.sendAuthorizedRequest(
      (token) => http.post(
        url,
        body: createFinksRequest
            .map((createFinkRequest) => createFinkRequest.toMap())
            .toList(),
        headers: _headers(token: token),
      ),
    );
    if (response.statusCode == 201) {
      return UserlessFinkResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(response.body);
    }
  }

  Future<String?> resumeFink({required int finkId}) async {
    final url = Uri.parse("$baseUrl/v1/users/finks/$finkId/resumed");
    final response = await _authenticationService.sendAuthorizedRequest(
      (token) => http.post(url, headers: _headers(token: token)),
    );
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception(response.body);
    }
  }

  Future<String?> developFink({required int finkId}) async {
    final url = Uri.parse("$baseUrl/v1/users/finks/$finkId/developed");
    final response = await _authenticationService.sendAuthorizedRequest(
      (token) => http.post(url, headers: _headers(token: token)),
    );
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception(response.body);
    }
  }

  Future<UserlessFinkResponse?> updateFink({
    required UpdateFinkRequest updateFinkRequest,
  }) async {
    final url = Uri.parse("$baseUrl/v1/users/finks/${updateFinkRequest.id}");
    final response = await _authenticationService.sendAuthorizedRequest(
      (token) => http.patch(
        url,
        body: jsonEncode(updateFinkRequest.toMap()),
        headers: _headers(token: token),
      ),
    );
    if (response.statusCode == 200) {
      return UserlessFinkResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(response.body);
    }
  }

  Future<void> deleteFink({required int finkId}) async {
    final url = Uri.parse("$baseUrl/v1/users/finks/$finkId");
    final response = await _authenticationService.sendAuthorizedRequest(
      (token) => http.delete(url, headers: _headers(token: token)),
    );
    if (response.statusCode != 204) {
      throw Exception(response.body);
    }
  }

  Future<UserlessFinkResponse?> getFinkById({required int finkId}) async {
    final url = Uri.parse("$baseUrl/v1/users/finks/$finkId");
    final response = await _authenticationService.sendAuthorizedRequest(
      (token) => http.get(url, headers: _headers(token: token)),
    );
    if (response.statusCode == 200) {
      return UserlessFinkResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(response.body);
    }
  }

  Future<List<UserlessFinkResponse>?> getUserFinks({
    required int finkId,
  }) async {
    final url = Uri.parse("$baseUrl/v1/users/finks/$finkId");
    final response = await _authenticationService.sendAuthorizedRequest(
      (token) => http.get(url, headers: _headers(token: token)),
    );
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data
          .map((jsonFink) => UserlessFinkResponse.fromJson(jsonFink))
          .toList();
    } else {
      throw Exception(response.body);
    }
  }

  Future<List<FinkResponse>?> getAllFinks() async {
    final url = Uri.parse("$baseUrl/v1/admin/finks");
    final response = await _authenticationService.sendAuthorizedRequest(
      (token) => http.get(url, headers: _headers(token: token)),
    );
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((jsonFink) => FinkResponse.fromJson(jsonFink)).toList();
    } else {
      throw Exception(response.body);
    }
  }

  Map<String, String> _headers({required String token}) => {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer $token',
  };
}
