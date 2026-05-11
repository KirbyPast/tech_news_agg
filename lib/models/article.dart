class Article {
    String title;
    String link;
    String ?description;
    DateTime ?publishedAt;
    String sourceName;

    Article({
        required this.title,
        required this.link,
        required this.sourceName,
         this.description,
         this.publishedAt,
});
}