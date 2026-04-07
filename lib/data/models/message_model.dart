library;

import 'package:isar_community/isar.dart';

part 'message_model.g.dart';

enum MessageType {
  system,
  notification,
  promotion,
  activity,
}

enum MessageStatus {
  unread,
  read,
}

@collection
class MessageModel {
  MessageModel();
  
  Id id = Isar.autoIncrement;
  
  String title = '';
  String content = '';
  String type = 'system';
  String status = 'unread';
  String? imageUrl;
  String? actionUrl;
  String? actionText;
  DateTime createdAt = DateTime.now();
  DateTime? readAt;
  
  MessageModel copyWith({
    Id? id,
    String? title,
    String? content,
    String? type,
    String? status,
    String? imageUrl,
    String? actionUrl,
    String? actionText,
    DateTime? createdAt,
    DateTime? readAt,
  }) {
    final model = MessageModel()
      ..id = id ?? this.id
      ..title = title ?? this.title
      ..content = content ?? this.content
      ..type = type ?? this.type
      ..status = status ?? this.status
      ..imageUrl = imageUrl ?? this.imageUrl
      ..actionUrl = actionUrl ?? this.actionUrl
      ..actionText = actionText ?? this.actionText
      ..createdAt = createdAt ?? this.createdAt
      ..readAt = readAt ?? this.readAt;
    return model;
  }
  
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'type': type,
      'status': status,
      'imageUrl': imageUrl,
      'actionUrl': actionUrl,
      'actionText': actionText,
      'createdAt': createdAt.toIso8601String(),
      'readAt': readAt?.toIso8601String(),
    };
  }
  
  factory MessageModel.fromMap(Map<String, dynamic> map) {
    final model = MessageModel()
      ..id = map['id'] ?? Isar.autoIncrement
      ..title = map['title'] ?? ''
      ..content = map['content'] ?? ''
      ..type = map['type'] ?? 'system'
      ..status = map['status'] ?? 'unread'
      ..imageUrl = map['imageUrl']
      ..actionUrl = map['actionUrl']
      ..actionText = map['actionText']
      ..createdAt = map['createdAt'] != null
          ? DateTime.parse(map['createdAt'])
          : DateTime.now()
      ..readAt = map['readAt'] != null
          ? DateTime.parse(map['readAt'])
          : null;
    return model;
  }
}
