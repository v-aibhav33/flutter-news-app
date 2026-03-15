class Article {

  final String title;
  final String imageUrl;
  final String source;
  final String date;
  final String description;

  Article({
    required this.title,
    required this.imageUrl,
    required this.source,
    required this.date,
    required this.description,
  });

  factory Article.fromJson(Map<String, dynamic> json) {

    return Article(
      title: json['title'] ?? "",
      imageUrl: json['urlToImage'] ?? "",
      source: json['source']['name'] ?? "",
      date: json['publishedAt'] ?? "",
      description: json['description'] ?? "",
    );
  }

  Map<String, dynamic> toMap() {

    return {
      "title": title,
      "imageUrl": imageUrl,
      "source": source,
      "date": date,
      "description": description,
    };
  }

  factory Article.fromMap(Map<String, dynamic> map) {

    return Article(
      title: map["title"],
      imageUrl: map["imageUrl"],
      source: map["source"],
      date: map["date"],
      description: map["description"],
    );
  }
}