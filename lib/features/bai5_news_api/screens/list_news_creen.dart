// lib/features/bai5_news_api/screens/list_news_screen.dart
import 'package:flutter/material.dart';
import '../services/news_service.dart';
import '../models/news_model.dart';
import 'detail_news_screen.dart';

class ListNewsScreen extends StatefulWidget {
  const ListNewsScreen({super.key});

  @override
  State<ListNewsScreen> createState() => _ListNewsScreenState();
}

class _ListNewsScreenState extends State<ListNewsScreen> {
  final NewsService _newsService = NewsService();

  final List<NewsArticle> _articles = [];
  bool _isLoading = false;
  bool _isFirstLoad = true;
  bool _hasMore = true;
  int _currentPage = 1;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchPage(loadMore: false);
  }

  Future<void> _fetchPage({required bool loadMore}) async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
      _error = null;
      if (!loadMore) {
        _isFirstLoad = true;
      }
    });

    final nextPage = loadMore ? _currentPage + 1 : 1;

    try {
      final newArticles = await _newsService.fetchNews(page: nextPage);

      setState(() {
        if (!loadMore) {
          _articles.clear();
        }

        // Thêm bài mới, tránh trùng (so sánh theo url)
        for (final a in newArticles) {
          final exists = _articles.any(
            (old) => old.url == a.url && a.url.isNotEmpty,
          );
          if (!exists) {
            _articles.add(a);
          }
        }

        _currentPage = nextPage;
        _hasMore = newArticles.length >= NewsService.pageSize;
      });
    } catch (e) {
      setState(() {
        _error = e.toString().replaceFirst("Exception: ", "");
      });
    } finally {
      setState(() {
        _isLoading = false;
        _isFirstLoad = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "📰 Tin tức mới nhất",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    // Lần load đầu & đang loading -> Skeleton
    if (_isFirstLoad && _isLoading) {
      return _loadingSkeleton();
    }

    // Nếu có lỗi và chưa có bản tin nào -> hiện lỗi rõ ràng
    if (_error != null && _articles.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _error!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => _fetchPage(loadMore: false),
                child: const Text("Thử lại"),
              ),
            ],
          ),
        ),
      );
    }

    // Nếu không lỗi nhưng cũng không có bài -> thông báo "Không có tin"
    if (_articles.isEmpty && !_isLoading) {
      return Center(
        child: Text(
          "Không tìm thấy tin tức nào trong 2 tháng gần đây.",
          style: TextStyle(color: Colors.grey.shade700),
        ),
      );
    }

    // Có dữ liệu -> hiển thị list + nút Xem thêm
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: _articles.length + 1, // +1 cho nút "Xem thêm"
      itemBuilder: (context, index) {
        if (index == _articles.length) {
          return _buildLoadMore();
        }

        final article = _articles[index];

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailNewsScreen(article: article),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Ảnh bài viết
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: Image.network(
                    article.urlToImage,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                // Nội dung
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        article.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        article.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Nút "Xem thêm tin tức"
  Widget _buildLoadMore() {
    if (!_hasMore) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Center(
          child: Text(
            "Đã hết tin trong 2 tháng gần đây.",
            style: TextStyle(color: Colors.grey.shade700),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Center(
        child: _isLoading
            ? const CircularProgressIndicator()
            : ElevatedButton(
                onPressed: () => _fetchPage(loadMore: true),
                child: const Text("Xem thêm tin tức"),
              ),
      ),
    );
  }

  // Skeleton loading lúc lần đầu mở
  Widget _loadingSkeleton() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: 6,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Container(
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    Container(height: 20, color: Colors.grey.shade400),
                    const SizedBox(height: 10),
                    Container(height: 16, color: Colors.grey.shade300),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
