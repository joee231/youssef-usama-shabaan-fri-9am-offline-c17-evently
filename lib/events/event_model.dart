class Event {
  final String id;
  final String userId;
  final String title;
  final String description;
  final String imageUrl;
  final DateTime dateTime;
  final String category;
  final bool isFavorite;

  Event({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.dateTime,
    required this.category,
    this.isFavorite = false,
  });

  Event copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    String? imageUrl,
    DateTime? dateTime,
    String? category,
    bool? isFavorite,
  }) {
    return Event(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      dateTime: dateTime ?? this.dateTime,
      category: category ?? this.category,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'dateTime': dateTime.toIso8601String(),
      'category': category,
      'isFavorite': isFavorite,
    };
  }

  factory Event.fromMap(Map<String, dynamic> map) {
    return Event(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      dateTime: DateTime.parse(map['dateTime']),
      category: map['category'] ?? '',
      isFavorite: (map['isFavorite'] ?? false) as bool,
    );
  }
}
