class ImageModel {
  int id;
  String url;
  String author;

  ImageModel(this.id, this.url, this.author);

  ImageModel.fromJson(Map<String, dynamic> parsedJson)
    : id = int.parse(parsedJson['id']),
      url = parsedJson['download_url'],
      author = parsedJson['author'];

  @override
  String toString() {
    return 'id: $id, url: $url, author: $author';
  }
}
