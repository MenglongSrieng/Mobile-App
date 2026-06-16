import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/open_library_service.dart';

class DetailScreen extends StatefulWidget {
  final Book book;
  const DetailScreen({Key? key, required this.book}) : super(key: key);

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final _service = OpenLibraryService();
  Map<String, dynamic>? _details;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _fetch();
  }

  Future<void> _fetch() async {
    setState(() => _loading = true);
    _details = await _service.fetchWorkDetails(widget.book.key);
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final coverUrl = widget.book.coverId != null
        ? 'https://covers.openlibrary.org/b/id/${widget.book.coverId}-L.jpg'
        : null;
    String parseDescription() {
      if (_details == null) return 'No description available.';
      final desc = _details!['description'] ?? _details!['excerpt'] ?? _details!['first_sentence'];
      if (desc == null) return 'No description available.';
      if (desc is String) return desc;
      if (desc is Map && desc['value'] is String) return desc['value'];
      return desc.toString();
    }

    return Scaffold(
      appBar: AppBar(title: Text(widget.book.title)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (coverUrl != null)
                    Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          coverUrl,
                          height: 260,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, progress) {
                            if (progress == null) return child;
                            return const SizedBox(
                              height: 260,
                              child: Center(child: CircularProgressIndicator()),
                            );
                          },
                          errorBuilder: (context, error, stack) =>
                              const SizedBox.shrink(),
                        ),
                      ),
                    ),
                  const SizedBox(height: 20),
                  Text(
                    widget.book.title,
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.book.authors.isNotEmpty
                        ? widget.book.authors.join(', ')
                        : 'Unknown author',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                  if (widget.book.firstPublishYear != null) ...[
                    const SizedBox(height: 8),
                    Chip(
                      avatar: const Icon(Icons.calendar_today, size: 16),
                      label: Text('First published ${widget.book.firstPublishYear}'),
                    ),
                  ],
                  const Divider(height: 32),
                  Text(
                    'About this book',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    parseDescription(),
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(height: 1.5),
                  ),
                ],
              ),
            ),
    );
  }
}
