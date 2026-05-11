import 'package:flutter/material.dart';
import '../models/news_site.dart';

class FeedSubscriptionTile extends StatelessWidget {
  const FeedSubscriptionTile({
    super.key,
    required this.site,
    required this.subscribed,
    required this.onChanged,
  });
  final NewsSite site;
  final bool subscribed;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      title: Text(site.name),
      subtitle: Text(site.category),
      value: subscribed,
      onChanged: (v) => onChanged,
    );
  }
}