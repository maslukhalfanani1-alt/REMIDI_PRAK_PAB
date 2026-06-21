class Article {
  final String title;
  final String content;
  final String imageUrl;

  Article({required this.title, required this.content, required this.imageUrl});

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? 'No Title',
      content: json['summary'] ?? 'No Content',
      imageUrl: json['image_url'] ?? '',
    );
  }
}