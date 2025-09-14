import 'package:finkup_flutter/model/enum/enums.dart';

class UserlessFinkResponse {
  final int id;
  final String title;
  final Category category;
  final String content;
  final DateTime createdAt;
  final DateTime lastUpdatedAt;

  UserlessFinkResponse({
    required this.id,
    required this.title,
    required this.category,
    required this.content,
    required this.createdAt,
    required this.lastUpdatedAt,
  });

  factory UserlessFinkResponse.fromJson(Map<String, dynamic> jsonBody) {
    return UserlessFinkResponse(
      id: jsonBody['id'] as int,
      title: jsonBody['title'],
      category: Category.values.byName(
        jsonBody['category'].toString().toLowerCase(),
      ),
      content: jsonBody['content'],
      createdAt: DateTime.parse(jsonBody['createdAt']),
      lastUpdatedAt: DateTime.parse(jsonBody['lastUpdatedAt']),
    );
  }
}
