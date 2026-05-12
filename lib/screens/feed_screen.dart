import 'package:flutter/material.dart';
import '../services/user_service.dart';
import '../services/storage_service.dart';
import '../services/feed_service.dart';
import '../data/feeds_list.dart';
import '../models/article.dart';
import '../widgets/article_tile.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key, required this.username, required this.userService, required this.refreshKey});
  final String username;
  final UserService userService;
  final int refreshKey;

  @override
  State<FeedScreen> createState() => FeedScreenState();
}

class FeedScreenState extends State<FeedScreen> {
  StorageService storage = StorageService();
  FeedService feedService = FeedService();

  List<Article> articles = [];
  bool loading = true;
  bool noSubscriptions = false;
  String? error;

  @override
  void initState() {
    super.initState();
    loadFeed();
  }

  @override
  void didUpdateWidget(covariant FeedScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refreshKey != widget.refreshKey) {
      loadFeed();
    }
  }

  Future<void> loadFeed() async {
    setState(() { loading = true; error = null; noSubscriptions = false; });
    try {
      List<String> ids = await storage.getSubscriptions(widget.username);
      var sites = kAvailableFeeds.where((s) => ids.contains(s.id)).toList();
      if (sites.isEmpty) {
        setState(() { noSubscriptions = true; loading = false; });
        return;
      }
      List<Article> fetched = await feedService.fetchAll(sites);
      setState(() { articles = fetched; loading = false; });
    } catch (e) {
      setState(() { error = e.toString(); loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return Center(child: CircularProgressIndicator());
    if (noSubscriptions) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('No subscriptions yet — go to the Subscriptions tab and pick some feeds.'),
          ],
        ),
      );
    }
    if (error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Failed to load: $error'),
            ElevatedButton(onPressed: loadFeed, child: Text('Retry')),
          ],
        ),
      );
    }
    return Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: IconButton(icon: Icon(Icons.refresh), onPressed: loadFeed),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: articles.length,
            itemBuilder: (_, i) => ArticleTile(article: articles[i]),
          ),
        ),
      ],
    );
  }
}
