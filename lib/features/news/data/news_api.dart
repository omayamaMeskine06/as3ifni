
import 'models/news_item.dart';
import '../../../core/services/news_service.dart';

Future<List<NewsItem>> getNews() async {
  final articles = await NewsService().getNews();

  return articles.map((article) {
    return NewsItem(
      id: article['id'] as int,
      title: article['title'] as String,
      titleAr: article['title_ar'] as String,
      summary: article['summary'] as String,
      summaryAr: article['summary_ar'] as String,
      source: article['source'] as String,
      publishedAt: article['published_at'] as String,
    );
  }).toList();
}
