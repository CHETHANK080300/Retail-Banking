// lib/domain/models/user_story.dart

class UserStory {
  final String id;
  final String title;
  final String description;
  final String image;
  final String action;

  UserStory({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.action,
  });

  factory UserStory.fromJson(Map<String, dynamic> json) {
    return UserStory(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      action: json['action'] ?? '',
    );
  }
}
