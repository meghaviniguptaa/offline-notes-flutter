class Note {
  String id;
  String title;
  String content;
  bool isSynced;

  Note({
    required this.id,
    required this.title,
    required this.content,
    this.isSynced = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'isSynced': isSynced,
    };
  }
}
