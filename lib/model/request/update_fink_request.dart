import 'package:finkup_flutter/model/enum/enums.dart';

class UpdateFinkRequest {
  int id;
  String? title;
  Category? category;
  String? content;

  UpdateFinkRequest({required this.id, this.title, this.category, this.content});

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category?.name.toUpperCase(),
      'content': content,
    };
  }
}
