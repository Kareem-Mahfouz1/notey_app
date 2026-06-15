class Note {
  final String id;
  final String title;
  final String body;
  final String userId;
  final DateTime createdAt;

  Note({
    required this.id,
    required this.title,
    required this.body,
    required this.userId,
    required this.createdAt,
  });

  Note copyWith({
    String? id,
    String? title,
    String? body,
    String? userId,
    DateTime? createdAt,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
