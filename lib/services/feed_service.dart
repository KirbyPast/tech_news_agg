import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:webfeed/webfeed.dart';
import '../models/article.dart';
import '../models/news_site.dart';

class FeedService {
  Future<List<Article>> fetchFeed(NewsSite site) async {
    final res = await http.get(Uri.parse(site.url));
    if(res.statusCode!= 200){
      throw Exception('HTTP ${res.statusCode} for ${site.name}');
    }
    final body = utf8.decode(res.bodyBytes, allowMalformed: true);

    final rss = RssFeed.parse(body);
    return rss.items?.map((i) => Article(
      title: i.title ?? '(no title)',
      link: i.link ?? '',
      description: i.description,
      content: i.content?.value,
      publishedAt: i.pubDate,
      sourceName: site.name,
    )).toList() ?? const [];
  }


  Future<List<Article>> fetchAll(List<NewsSite> sites) async {
    final results = await Future.wait(
      sites.map((s) async {
        try {return await fetchFeed(s); }
        catch (_) {return <Article> []; }
      }),
    );
    final all = results.expand((x) => x).toList();
    all.sort((a,b) {
      final da = a.publishedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      final db = b.publishedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      return db.compareTo(da);
    });
    return all;
  }
}