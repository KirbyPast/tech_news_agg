class Article {
    String title;
    String link;
    String ?description;
    String ?content;
    DateTime ?publishedAt;
    String sourceName;

    Article({
        required this.title,
        required this.link,
        required this.sourceName,
         this.description,
         this.content,
         this.publishedAt,
});
}