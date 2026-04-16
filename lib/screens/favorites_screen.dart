import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/news_provider.dart';
import '../utils/app_colors.dart';
import '../widgets/ empty_view.dart';
import '../widgets/article_card.dart';


class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewsProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Bài viết yêu thích'),
      ),
      body: provider.favoriteArticles.isEmpty
          ? const EmptyView(
        title: 'Chưa có bài viết yêu thích',
        message: 'Hãy nhấn tim ở bài viết để lưu lại.',
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: provider.favoriteArticles.length,
        itemBuilder: (context, index) {
          final article = provider.favoriteArticles[index];
          return ArticleCard(article: article);
        },
      ),
    );
  }
}