class NoteModel {
  final String id;
  final DateTime createdAt;
  final String name;
  final String content;
  bool favourite; 
  NoteModel({
    required this.id,
    required this.createdAt,
    required this.name,
    required this.content,
    this.favourite=false,
  });

  // JSON → Dart
  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      id: json['id'],
      createdAt: DateTime.parse(json['created_at']),
      name: json['name'],
      content: json['content'],
        favourite: json['favourite'] ?? false,
    );
  }

  // Dart → JSON
 Map<String, dynamic> toJson() {
  return {
    'name': name,
    'content': content,
     'favourite': favourite,
  };
}

}
