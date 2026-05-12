import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/article.dart';
import '../screens/article_detail_screen.dart';

class ArticleTile extends StatelessWidget {
  const ArticleTile({super.key, required this.article});
  final Article article;

  @override
  Widget build(BuildContext context) {
    final date = article.publishedAt;
    final formattedDate = date != null
        ? DateFormat.yMd().add_Hm().format(date)
        : '';
    final subtitle = formattedDate.isEmpty
        ? article.sourceName
        : '${article.sourceName} • $formattedDate';

    return ListTile(
      title: Text(article.title, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Text(subtitle),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ArticleDetailScreen(article: article),
          ),
        );
      },
    );
  }
}