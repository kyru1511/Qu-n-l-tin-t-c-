class News {
  final String id;
  final String title;
  final String description;
  final String content;
  final String imageUrl;
  final DateTime publishedAt;
  bool isFavorite;

  News({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.publishedAt,
    this.isFavorite = false,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'].toString(),
      title: json['title'] ?? 'No Title',
      // API ban đầu dùng 'body' thay vì 'description'
      description: json['body']?.toString().substring(0, 50) ?? 'No Description',
      content: json['body'] ?? 'No Content',
      imageUrl: 'https://picsum.photos/seed/${json['id']}/400/200',
      publishedAt: DateTime.now(),
    );
  }
}
