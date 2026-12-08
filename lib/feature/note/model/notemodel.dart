import 'package:cloud_firestore/cloud_firestore.dart';

class NoteModel {
  final String id;
  final String title;
  final String content;
  final String image;
  final DateTime createdAt;
  final String userId;

  NoteModel({
    required this.id,
    required this.title,
    required this.content,
    required this.image,
    required this.createdAt,
    required this.userId,
  });

  factory NoteModel.fromJson(Map<String, dynamic> json, {String? id}) {
    return NoteModel(
      id: id ?? json['id'] ?? '',
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      image: json['image'] ?? '',
      createdAt: _parseDate(json['createdAt']),
      userId: json['userId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'image': image,
      'createdAt': Timestamp.fromDate(createdAt),
      'userId': userId,
    };
  }

  static DateTime _parseDate(dynamic value) {
    if (value is Timestamp) return value.toDate();
    if (value is String) return DateTime.tryParse(value) ?? DateTime.now();
    return DateTime.now();
  }
}
