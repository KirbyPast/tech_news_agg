import 'package:flutter/material.dart';
import '../services/user_service.dart';
import '../services/storage_service.dart';
import '../services/feed_service.dart';
import '../data/feeds_list.dart';
import 'subscriptions_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.username, required this.userService});
  final String username;
  final UserService userService; 
  

  @override
  State<HomeScreen> createState() => HomeScreenState();

}

class HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TechNewsAgg')),
      body: IndexedStack(
        index: selectedIndex,
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(
                  onPressed: () async {
                    final articles = await FeedService().fetchFeed(kAvailableFeeds.first);
                    print('Fetched ${articles.length} articles');
                  },
                  child: const Text('Test fetch (8.1)'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final articles = await FeedService().fetchAll(kAvailableFeeds.take(3).toList());
                    print('fetchAll combined: ${articles.length} articles');
                  },
                  child: const Text('Test fetchAll (8.2)'),
                ),
              ],
            ),
          ),
          SubscriptionsScreen(username: widget.username, userService: widget.userService),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (i) => setState(() => selectedIndex = i),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.rss_feed), label: 'Feed'),
          BottomNavigationBarItem(icon: Icon(Icons.checklist), label: 'Subscriptions'),
        ]
      ),
    );
  }
}
