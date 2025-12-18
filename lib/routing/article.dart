class Article {
  final String title;
  final String description;
  final String content;
  final String imageUrl;
  final String url;

  Article({
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.url,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? 'Không có tiêu đề',
      description: json['description'] ?? 'Không có mô tả',
      content: json['content'] ?? 'Nội dung đang được cập nhật...',
      imageUrl: json['urlToImage'] ?? '',
      url: json['url'] ?? '',
    );
  }
}
