class Message {
  final String id;
  final String senderName;
  final String text;
  final DateTime timestamp;
  final bool isUser;
  final List<String> images;

  Message({
    required this.id,
    required this.senderName,
    required this.text,
    required this.timestamp,
    required this.isUser,
    this.images = const [],
  });
}

class ChatSession {
  final String id;
  final String title;
  final String subtitle;
  final DateTime timestamp;
  final List<Message> messages;
  final int unreadCount;
  final String? avatarUrl;

  ChatSession({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.timestamp,
    required this.messages,
    this.unreadCount = 0,
    this.avatarUrl,
  });

  ChatSession copyWith({
    String? id,
    String? title,
    String? subtitle,
    DateTime? timestamp,
    List<Message>? messages,
    int? unreadCount,
    String? avatarUrl,
  }) {
    return ChatSession(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      timestamp: timestamp ?? this.timestamp,
      messages: messages ?? this.messages,
      unreadCount: unreadCount ?? this.unreadCount,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}

class FolderItem {
  final String id;
  final String name;
  final String description;
  final int fileCount;
  final String size;
  final int iconCode;
  final List<String> files;

  FolderItem({
    required this.id,
    required this.name,
    required this.description,
    required this.fileCount,
    required this.size,
    required this.iconCode,
    required this.files,
  });
}

class ContactItem {
  final String id;
  final String name;
  final String email;
  final String phone;
  final int avatarColorValue;
  final String jobTitle;
  final String bio;

  ContactItem({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.avatarColorValue,
    required this.jobTitle,
    required this.bio,
  });
}
