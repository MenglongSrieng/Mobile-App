import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/book.dart';

class OpenLibraryService {
  static const _base = 'https://openlibrary.org';

  Future<List<Book>> searchBooks(String query) async {
    final url = Uri.parse('$_base/search.json?q=${Uri.encodeComponent(query)}');
    final res = await http.get(url);
    if (res.statusCode != 200) return [];
    final map = json.decode(res.body) as Map<String, dynamic>;
    final docs = map['docs'] as List<dynamic>;
    return docs.map((d) => Book.fromJson(d as Map<String, dynamic>)).toList();
  }

  Future<Map<String, dynamic>?> fetchWorkDetails(String workKey) async {
    // workKey example: /works/OL12345W
    final key = workKey.startsWith('/') ? workKey : '/works/$workKey';
    final url = Uri.parse('$_base$key.json');
    final res = await http.get(url);
    if (res.statusCode != 200) return null;
    return json.decode(res.body) as Map<String, dynamic>;
  }
}
