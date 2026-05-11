
import '../models/news_site.dart';

List<NewsSite> kAvailableFeeds = [
  NewsSite(
    id: 'hn_frontpage',
    name: 'Hacker News (front page)',
    url: 'https://hnrss.org/frontpage',
    category: 'General',
  ),
  NewsSite(
    id: 'verge',
    name: 'The Verge',
    url: 'https://www.theverge.com/rss/index.xml',
    category: 'General',
  ),
  NewsSite(
    id: 'ars_technica',
    name: 'Ars Technica',
    url: 'https://feeds.arstechnica.com/arstechnica/index',
    category: 'General',
  ),
  NewsSite(
    id: 'techcrunch',
    name: 'TechCrunch',
    url: 'https://techcrunch.com/feed/',
    category: 'Startups',
  ),
  NewsSite(
    id: 'engadget',
    name: 'Engadget',
    url: 'https://www.engadget.com/rss.xml',
    category: 'Gadgets',
  ),
  NewsSite(
    id: 'wired',
    name: 'Wired',
    url: 'https://www.wired.com/feed/rss',
    category: 'General',
  ),
  NewsSite(
    id: 'css_tricks',
    name: 'CSS-Tricks',
    url: 'https://css-tricks.com/feed/',
    category: 'Programming',
  ),
  NewsSite(
    id: 'smashing',
    name: 'Smashing Magazine',
    url: 'https://www.smashingmagazine.com/feed/',
    category: 'Programming',
  ),
  NewsSite(
    id: 'mit_tech_review',
    name: 'MIT Technology Review',
    url: 'https://www.technologyreview.com/feed/',
    category: 'Research',
  ),
  NewsSite(
    id: 'hn_show',
    name: 'Hacker News (Show HN)',
    url: 'https://hnrss.org/show',
    category: 'Indie',
  ),
];
