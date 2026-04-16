class Article {
  final int id;
  final String title;
  final String description;
  final String content;
  final String imageUrl;
  final DateTime publishedAt;

  Article({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.publishedAt,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    final int id = json['id'] ?? 0;
    final String title = json['title'] ?? '';
    final String body = json['body'] ?? '';

    return Article(
      id: id,
      title: _capitalize(title),
      description: body.length > 80 ? '${body.substring(0, 80)}...' : body,
      content: body,
      imageUrl: 'https://picsum.photos/seed/news$id/600/400',
      publishedAt: DateTime.now().subtract(Duration(days: id % 30)),
    );
  }

  static String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }
}