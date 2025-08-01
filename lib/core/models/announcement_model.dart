class Announcement {
  final String title;
  final String message;
  final DateTime date;
  final String? imageUrl;

  Announcement({
    required this.title,
    required this.message,
    required this.date,
    this.imageUrl,
  });

  // Create Announcement from JSON
  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      title: json['title'],
      message: json['message'],
      date: DateTime.parse(json['date']),
      imageUrl: json['imageUrl'],
    );
  }

  // Convert Announcement to JSON
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'message': message,
      'date': date.toIso8601String(),
      'imageUrl': imageUrl,
    };
  }
}
