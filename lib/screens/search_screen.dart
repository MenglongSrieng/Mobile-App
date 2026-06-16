import 'package:flutter/material.dart';
import '../services/open_library_service.dart';
import '../models/book.dart';
import '../widgets/book_list_item.dart';
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _service = OpenLibraryService();
  final _controller = TextEditingController();
  List<Book> _books = [];
  bool _loading = false;

  Future<void> _doSearch() async {
    final q = _controller.text.trim();
    if (q.isEmpty) return;
    setState(() => _loading = true);
    _books = await _service.searchBooks(q);
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(hintText: 'Search books...'),
                    onSubmitted: (_) => _doSearch(),
                  ),
                ),
                IconButton(onPressed: _doSearch, icon: const Icon(Icons.search))
              ],
            ),
            const SizedBox(height: 12),
            _loading
                ? const CircularProgressIndicator()
                : Expanded(
                    child: ListView.builder(
                      itemCount: _books.length,
                      itemBuilder: (c, i) => BookListItem(
                        book: _books[i],
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => DetailScreen(book: _books[i])),
                        ),
                      ),
                    ),
                  )
          ],
        ),
      ),
    );
  }
}
