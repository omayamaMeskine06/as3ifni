class NewsItem {
  final int? id;
  final String title;
  final String summary;
  final String source;
  final String publishedAt;

  const NewsItem({
    this.id,
    required this.title,
    this.summary = '',
    this.source = '',
    this.publishedAt = '',
  });

  factory NewsItem.fromMap(Map<String, dynamic> map) => NewsItem(
        id: map['id'] as int?,
        title: (map['title'] ?? '') as String,
        summary: (map['summary'] ?? '') as String,
        source: (map['source'] ?? '') as String,
        publishedAt: (map['published_at'] ?? '') as String,
      );

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'title': title,
        'summary': summary,
        'source': source,
        'published_at': publishedAt,
      };
}