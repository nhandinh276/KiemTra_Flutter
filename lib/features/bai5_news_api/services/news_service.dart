// lib/features/bai5_news_api/services/news_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class NewsService {
  static const String _baseUrl = "https://newsapi.org/v2/everything";
  static const String _apiKey =
      "bffa95b20e0b4ddbb59c33e3b86aa4ec"; // API key của bạn

  // Số bài viết mỗi trang
  static const int pageSize = 10;

  /// Lấy danh sách tin tức trong vòng **1 tháng gần đây**
  Future<List<NewsArticle>> fetchNews({int page = 1}) async {
    final now = DateTime.now();

    // GIỚI HẠN CHỈ 1 THÁNG (30 ngày)
    final from = now.subtract(const Duration(days: 30));

    // Format ngày thành yyyy-MM-dd
    String formatDate(DateTime d) {
      return "${d.year.toString().padLeft(4, '0')}-"
          "${d.month.toString().padLeft(2, '0')}-"
          "${d.day.toString().padLeft(2, '0')}";
    }

    final fromStr = formatDate(from);

    final uri = Uri.parse(
      "$_baseUrl"
      "?q=tesla"
      "&from=$fromStr"
      "&sortBy=publishedAt"
      "&pageSize=$pageSize"
      "&page=$page"
      "&apiKey=$_apiKey",
    );

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List articles = data["articles"] ?? [];

      return articles.map((e) => NewsArticle.fromJson(e)).toList();
    } else {
      throw Exception("Lỗi tải tin tức: HTTP ${response.statusCode}");
    }
  }
}
