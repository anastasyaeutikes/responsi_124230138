class NewsItem {
  final int id;
  final String title;
  final String imageUrl;
  final String summary;
  final String publishedAt;
  final String url;
  final String newsSite;

  NewsItem({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.summary,
    required this.publishedAt,
    required this.url,
    required this.newsSite,
  });

  factory NewsItem.fromJson(Map<String, dynamic> json) {
    return NewsItem(
      id: json['id'],
      title: json['title'],
      imageUrl: json['image_url'] ?? '',
      summary: json['summary'] ?? 'No summary available.',
      publishedAt: json['published_at'],
      url: json['url'],
      newsSite: json['news_site'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'image_url': imageUrl,
      'summary': summary,
      'published_at': publishedAt,
      'url': url,
      'news_site': newsSite,
    };
  }
}