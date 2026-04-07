library;

import 'package:isar_community/isar.dart';

part 'feedback_model.g.dart';

enum FeedbackType {
  suggestion,
  bug,
  feature,
  other,
}

enum FeedbackStatus {
  pending,
  processing,
  resolved,
  closed,
}

@collection
class FeedbackModel {
  FeedbackModel();
  
  Id id = Isar.autoIncrement;
  
  String title = '';
  String content = '';
  String type = 'suggestion';
  String status = 'pending';
  List<String> images = [];
  String? contact;
  String? userId;
  String? reply;
  DateTime? replyAt;
  DateTime createdAt = DateTime.now();
  DateTime updatedAt = DateTime.now();
  
  FeedbackModel copyWith({
    Id? id,
    String? title,
    String? content,
    String? type,
    String? status,
    List<String>? images,
    String? contact,
    String? userId,
    String? reply,
    DateTime? replyAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    final model = FeedbackModel()
      ..id = id ?? this.id
      ..title = title ?? this.title
      ..content = content ?? this.content
      ..type = type ?? this.type
      ..status = status ?? this.status
      ..images = images ?? this.images
      ..contact = contact ?? this.contact
      ..userId = userId ?? this.userId
      ..reply = reply ?? this.reply
      ..replyAt = replyAt ?? this.replyAt
      ..createdAt = createdAt ?? this.createdAt
      ..updatedAt = updatedAt ?? this.updatedAt;
    return model;
  }
  
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'type': type,
      'status': status,
      'images': images,
      'contact': contact,
      'userId': userId,
      'reply': reply,
      'replyAt': replyAt?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
  
  factory FeedbackModel.fromMap(Map<String, dynamic> map) {
    final model = FeedbackModel()
      ..id = map['id'] ?? Isar.autoIncrement
      ..title = map['title'] ?? ''
      ..content = map['content'] ?? ''
      ..type = map['type'] ?? 'suggestion'
      ..status = map['status'] ?? 'pending'
      ..images = map['images'] != null
          ? List<String>.from(map['images'])
          : []
      ..contact = map['contact']
      ..userId = map['userId']
      ..reply = map['reply']
      ..replyAt = map['replyAt'] != null
          ? DateTime.parse(map['replyAt'])
          : null
      ..createdAt = map['createdAt'] != null
          ? DateTime.parse(map['createdAt'])
          : DateTime.now()
      ..updatedAt = map['updatedAt'] != null
          ? DateTime.parse(map['updatedAt'])
          : DateTime.now();
    return model;
  }
}
