import 'models/news_item.dart';

// PLACEHOLDER: Naciba tbedal el function
// naciba 5alli same name w return type.
Future<List<NewsItem>> getNews() async {
  await Future.delayed(const Duration(milliseconds: 300));
  return const [
    NewsItem(
      id: 1,
      title: 'Sample: Stay hydrated during heat waves',
      summary: 'Sample item. Drink water regularly and avoid direct sun.',
      source: 'Sample source',
      publishedAt: '2026-12-10',
    ),
    NewsItem(
      id: 2,
      title: 'Sample: First aid course this weekend',
      summary: 'Sample item. Learn CPR and basic wound care.',
      source: 'Sample source',
      publishedAt: '2026-12-08',
    ),
    NewsItem(
      id: 3,
      title: 'Sample: Check your emergency contacts',
      summary: 'Sample item. Keep your contact list up to date.',
      source: 'Sample source',
      publishedAt: '2026-12-05',
    ),
  ];
}