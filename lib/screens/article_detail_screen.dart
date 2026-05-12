import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:html/parser.dart' as html_parser;
import '../models/article.dart';

class ArticleDetailScreen extends StatelessWidget {
  const ArticleDetailScreen({super.key, required this.article});
  final Article article;

  String get _bodyText {
    final raw = article.content ?? article.description;
    if (raw == null || raw.isEmpty) return '';
    return html_parser.parse(raw).body?.text.trim() ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final date = article.publishedAt;
    final formattedDate = date != null ? DateFormat.yMd().add_Hm().format(date) : '';
    final body = _bodyText;

    return Scaffold(
      appBar: AppBar(title: Text(article.sourceName)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(article.title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(
              formattedDate.isEmpty
                  ? article.sourceName
                  : '${article.sourceName} • $formattedDate',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            Text(body.isEmpty ? '(No preview available — use "Open in browser".)' : body),
          ],
        ),
      ),
    );
  }
}