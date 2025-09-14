import 'package:finkup_flutter/model/enum/enums.dart';
import 'package:finkup_flutter/model/response/user_response.dart';

class FinkResponse {
  final int id;
  final String title;
  final Category category;
  final String content;
  final DateTime createdAt;
  final DateTime lastUpdatedAt;
  final UserResponse user;

  FinkResponse({
    required this.id,
    required this.title,
    required this.category,
    required this.content,
    required this.createdAt,
    required this.lastUpdatedAt,
    required this.user,
  });

  factory FinkResponse.fromJson(Map<String, dynamic> jsonBody) {
    return FinkResponse(
      id: jsonBody['id'] as int,
      title: jsonBody['title'],
      category: Category.values.byName(
        jsonBody['category'].toString().toLowerCase(),
      ),
      content: jsonBody['content'],
      createdAt: DateTime.parse(jsonBody['createdAt']),
      lastUpdatedAt: DateTime.parse(jsonBody['lastUpdatedAt']),
      user: UserResponse.fromJson(jsonBody['user']),
    );
  }
}
