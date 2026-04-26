class Announcement {
  final String id;
  final String title;
  final String content;
  final String author;
  final DateTime publishDate;
  final String priority;
  final bool isRead;
  final String? category;

  Announcement({
    required this.id,
    required this.title,
    required this.content,
    required this.author,
    required this.publishDate,
    this.priority = 'Normal',
    this.isRead = false,
    this.category,
  });

  Announcement copyWith({
    String? id,
    String? title,
    String? content,
    String? author,
    DateTime? publishDate,
    String? priority,
    bool? isRead,
    String? category,
  }) {
    return Announcement(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      author: author ?? this.author,
      publishDate: publishDate ?? this.publishDate,
      priority: priority ?? this.priority,
      isRead: isRead ?? this.isRead,
      category: category ?? this.category,
    );
  }
}
