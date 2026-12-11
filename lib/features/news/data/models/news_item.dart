class NewsItem {
  final int? id;
  final String title;
  final String titleAr;
  final String summary;
  final String summaryAr;
  final String source;
  final String publishedAt;

  const NewsItem({
    this.id,
    required this.title,
    this.titleAr = '',
    this.summary = '',
    this.summaryAr = '',
    this.source = '',
    this.publishedAt = '',
  });

  factory NewsItem.fromMap(Map<String, dynamic> map) => NewsItem(
        id: map['id'] as int?,
        title: (map['title'] ?? '') as String,
        titleAr: (map['title_ar'] ?? '') as String,
        summary: (map['summary'] ?? '') as String,
        summaryAr: (map['summary_ar'] ?? '') as String,
        source: (map['source'] ?? '') as String,
        publishedAt: (map['published_at'] ?? '') as String,
      );

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'title': title,
        'title_ar': titleAr,
        'summary': summary,
        'summary_ar': summaryAr,
        'source': source,
        'published_at': publishedAt,
      };

  
  // If the Arabic text is missing, the English one is shown instead
  String titleFor(String lang) =>
      (lang == 'ar' && titleAr.isNotEmpty) ? titleAr : title;

  String summaryFor(String lang) =>
      (lang == 'ar' && summaryAr.isNotEmpty) ? summaryAr : summary;
}