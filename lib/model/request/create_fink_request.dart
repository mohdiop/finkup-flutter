import 'package:finkup_flutter/model/enum/enums.dart';

class CreateFinkRequest {
  String title;
  Category category;
  String content;

  CreateFinkRequest({
    required this.title,
    required this.category,
    required this.content,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category.name.toUpperCase(),
      'content': content,
    };
  }
}
