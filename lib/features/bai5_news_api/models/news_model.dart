// lib/features/bai5_news_api/models/news_model.dart

class NewsArticle {
  final String title;
  final String description;
  final String content;
  final String urlToImage;
  final String url;

  NewsArticle({
    required this.title,
    required this.description,
    required this.content,
    required this.urlToImage,
    required this.url,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      title: (json['title'] ?? '') as String,
      description: (json['description'] ?? '') as String,
      content: (json['content'] ?? '') as String,
      urlToImage:
          (json['urlToImage'] ??
                  'https://via.placeholder.com/800x400?text=No+Image')
              as String,
      url: (json['url'] ?? '') as String,
    );
  }
}
