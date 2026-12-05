class NewsModel {
  ///////jjjjjj
  List<Articles> articles;
  NewsModel({required this.articles});

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      articles: json['articles']
          .map<Articles>(
            (e) => Articles(
              author: e['author'] ?? "",
              content: e['content'] ?? "",
              description: e['description'] ?? "",
              publishedAt: e['publishedAt'] ?? "",
              title: e['title'] ?? "",
              url: e['url'] ?? "",
              urtToImage: e['urtToImage'] ?? "",
            ),
          )
          .toList(),
    );
  }
}

class Articles {
  String author;
  String title;
  String description;
  String url;
  String urtToImage;
  String publishedAt;
  String content;

  Articles({
    required this.author,
    required this.content,
    required this.description,
    required this.publishedAt,
    required this.title,
    required this.url,
    required this.urtToImage,
  });
}
