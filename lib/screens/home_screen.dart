import 'package:flutter/material.dart';
import '../services/user_service.dart';
import 'subscriptions_screen.dart';
import 'feed_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.username, required this.userService});
  final String username;
  final UserService userService; 
  

  @override
  State<HomeScreen> createState() => HomeScreenState();

}

class HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  int feedRefreshKey = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TechNewsAgg')),
      body: IndexedStack(
        index: selectedIndex,
        children: [
          FeedScreen(username: widget.username, userService: widget.userService, refreshKey: feedRefreshKey),
          SubscriptionsScreen(username: widget.username, userService: widget.userService),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (i) => setState(() {
          if (i == 0 && selectedIndex != 0) feedRefreshKey++;
          selectedIndex = i;
        }),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.rss_feed), label: 'Feed'),
          BottomNavigationBarItem(icon: Icon(Icons.checklist), label: 'Subscriptions'),
        ]
      ),
    );
  }
}
