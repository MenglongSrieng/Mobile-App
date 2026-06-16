class Book {
  final String title;
  final List<String> authors;
  final int? coverId;
  final int? firstPublishYear;
  final String key;

  Book({
    required this.title,
    required this.authors,
    this.coverId,
    this.firstPublishYear,
    required this.key,
  });

  factory Book.fromJson(Map<String, dynamic> j) {
    return Book(
      title: j['title'] ?? 'No title',
      authors: j['author_name'] != null
          ? List<String>.from(j['author_name'])
          : <String>[],
      coverId: j['cover_i'],
      firstPublishYear: j['first_publish_year'],
      key: j['key'] ?? '',
    );
  }
}
