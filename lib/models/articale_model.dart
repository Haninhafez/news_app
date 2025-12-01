import 'package:flutter/foundation.dart';

class ArticaleModel {
  final String title;
  final String? description;
  final String? image;
  final String content;
  ArticaleModel({
    required this.title,
    required this.description,
    required this.image,
    required this.content,
  });
  factory ArticaleModel.fromJson(Map<String, dynamic> json) {
    return ArticaleModel(
      content: json["url"],
      title: json["title"],
      description: json["description"],
      image: json["urlToImage"],
    );
  }
}
