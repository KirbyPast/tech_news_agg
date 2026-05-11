import 'package:flutter/material.dart';
import '../data/feeds_list.dart';
import '../services/storage_service.dart';
import '../services/user_service.dart';

class SubscriptionsScreen extends StatefulWidget {
  const SubscriptionsScreen({super.key, required this.username, required this.userService});
  final String username;
  final UserService userService;
  
  @override
  State<SubscriptionsScreen> createState() => _SubscriptionsScreenState();
}

class _SubscriptionsScreenState extends State<SubscriptionsScreen> {
  final StorageService storage = StorageService();
  Set<String> subscribed = {};

  @override
  void initState(){
    super.initState();
    loadSubscriptions();
  }

  Future<void> loadSubscriptions() async{
    final ids = await storage.getSubscriptions(widget.username);
    setState(() => subscribed = Set.from(ids));
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: kAvailableFeeds.length,
      itemBuilder: (_, i) {
        final feed = kAvailableFeeds[i];
        return CheckboxListTile(
          title: Text(feed.name),
          subtitle: Text(feed.category),
          value: subscribed.contains(feed.id),
          onChanged: (checked) async {
            setState(() {
              if (checked == true) { subscribed.add(feed.id); }
              else { subscribed.remove(feed.id); }
            });
            await storage.setSubscriptions(widget.username, subscribed.toList());
          },
        );
        
      },
    );
  }
}