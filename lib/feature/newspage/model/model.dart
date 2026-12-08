class NewsModel {
  final String title;
  final String description;
  final String content;
  final String image;
  final String url;
  final String publishedAt;
  final String sourceName;

  NewsModel({
    required this.title,
    required this.description,
    required this.content,
    required this.image,
    required this.url,
    required this.publishedAt,
    required this.sourceName,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      content: json['content'] ?? '',
      image: json['image'] ?? '',
      url: json['url'] ?? '',
      publishedAt: json['publishedAt'] ?? '',
      sourceName: json['source']?['name'] ?? '',
    );
  }
}
