import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:readsmart/bookmark_provider.dart';
import 'package:readsmart/reader_screen.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookmarkProvider = Provider.of<BookmarkProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookmarks'),
      ),
      body: bookmarkProvider.bookmarks.isEmpty
          ? const Center(
              child: Text('No bookmarks yet.'),
            )
          : ListView.builder(
              itemCount: bookmarkProvider.bookmarks.length,
              itemBuilder: (context, index) {
                final bookmark = bookmarkProvider.bookmarks[index];
                return ListTile(
                  title: Text(bookmark.bookTitle),
                  subtitle: Text('Page ${bookmark.page} - ${bookmark.text}'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ReaderScreen(bookTitle: bookmark.bookTitle),
                      ),
                    );
                  },
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      bookmarkProvider.removeBookmark(bookmark);
                       ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Bookmark removed!')),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
