import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:readsmart/bookmark.dart';
import 'package:readsmart/bookmark_provider.dart';

class ReaderScreen extends StatefulWidget {
  final String bookTitle;

  const ReaderScreen({super.key, required this.bookTitle});

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  final String _text =
      '''Once upon a time, in a faraway land, there lived a curious programmer who wanted to build a beautiful eBook reader app. The programmer discovered a magical tool called Flutter, which allowed them to create stunning user interfaces with ease.\n\nAs they delved deeper into the world of Flutter, they learned about widgets, state management, and the power of creating reusable components. They spent many hours crafting the perfect reading experience, with elegant fonts, smooth scrolling, and intuitive controls.\n\nThe programmer decided to add features like highlighting and bookmarking, so that readers could easily save their favorite passages and return to them later. They used a `SelectableText` widget to allow users to select text and then displayed a custom toolbar with options to highlight or copy the selected text.\n\nFor bookmarking, they added a simple icon in the app bar. When the user tapped the bookmark icon, the page number was saved, and a visual indicator was added to the page. The user could then view a list of all their bookmarks and jump to any bookmarked page with a single tap.\n\nFinally, the app was complete. The programmer was proud of their creation and shared it with the world. Readers everywhere rejoiced, for they now had a beautiful and functional eBook reader that they could carry with them wherever they went.''';

  List<TextRange> _highlights = [];
  TextSelection _currentSelection = const TextSelection.collapsed(offset: -1);
  bool _isBookmarked = false;

 @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Check if the book is already bookmarked when the widget is first built
    final bookmarkProvider = Provider.of<BookmarkProvider>(context, listen: false);
    setState(() {
      _isBookmarked = bookmarkProvider.bookmarks.any((b) => b.bookTitle == widget.bookTitle);
    });
  }
  
  TextSpan _buildTextSpan(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final defaultTextColor = isDarkMode ? Colors.white70 : Colors.black87;
    final highlightColor = isDarkMode ? Colors.amber.withOpacity(0.5) : Colors.yellow;

    final List<TextSpan> children = [];
    int lastIndex = 0;

    final sortedHighlights = List<TextRange>.from(_highlights);
    sortedHighlights.sort((a, b) => a.start.compareTo(b.start));

    for (final range in sortedHighlights) {
      if (range.start > lastIndex) {
        children.add(TextSpan(text: _text.substring(lastIndex, range.start)));
      }
      children.add(
        TextSpan(
          text: _text.substring(range.start, range.end),
          style: TextStyle(backgroundColor: highlightColor),
        ),
      );
      lastIndex = range.end;
    }

    if (lastIndex < _text.length) {
      children.add(TextSpan(text: _text.substring(lastIndex)));
    }

    return TextSpan(
      children: children,
      style: theme.textTheme.bodyMedium?.copyWith(
        color: defaultTextColor,
        height: 1.5,
      ),
    );
  }
  
  void _addHighlight(TextRange newRange) {
      setState(() {
          _highlights.add(newRange);
          _highlights = _mergeRanges(_highlights);
      });
  }

  List<TextRange> _mergeRanges(List<TextRange> ranges) {
    if (ranges.isEmpty) {
      return [];
    }
    
    final sortedRanges = List<TextRange>.from(ranges);
    sortedRanges.sort((a, b) => a.start.compareTo(b.start));

    final List<TextRange> merged = [];
    TextRange current = sortedRanges.first;

    for (int i = 1; i < sortedRanges.length; i++) {
      final TextRange next = sortedRanges[i];
      if (current.end >= next.start) {
        current = TextRange(
          start: current.start,
          end: (next.end > current.end) ? next.end : current.end,
        );
      } else {
        merged.add(current);
        current = next;
      }
    }
    merged.add(current);

    return merged;
  }

  @override
  Widget build(BuildContext context) {
    final bookmarkProvider = Provider.of<BookmarkProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.bookTitle),
        actions: [
            IconButton(
                icon: Icon(_isBookmarked ? Icons.bookmark : Icons.bookmark_border),
                tooltip: 'Bookmark Page',
                onPressed: () {
                    if (_isBookmarked) {
                      final bookmarkToRemove = bookmarkProvider.bookmarks.firstWhere((b) => b.bookTitle == widget.bookTitle);
                      bookmarkProvider.removeBookmark(bookmarkToRemove);
                       ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Bookmark removed!')),
                      );
                    } else {
                      final newBookmark = Bookmark(
                        bookTitle: widget.bookTitle,
                        page: 1, 
                        text: _text.substring(0, 100), 
                      );
                      bookmarkProvider.addBookmark(newBookmark);
                       ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Bookmark added!')),
                      );
                    }
                    setState(() {
                      _isBookmarked = !_isBookmarked;
                    });
                },
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: SelectableText.rich(
          _buildTextSpan(context),
          onSelectionChanged: (selection, cause) {
            setState(() {
                _currentSelection = selection;
            });
          },
          contextMenuBuilder: (context, editableTextState) {
            final List<ContextMenuButtonItem> buttonItems = [];
             if (_currentSelection.isValid && !_currentSelection.isCollapsed) {
                buttonItems.add(
                    ContextMenuButtonItem(
                        onPressed: () {
                            _addHighlight(TextRange(start: _currentSelection.start, end: _currentSelection.end));
                            editableTextState.hideToolbar();
                        },
                        type: ContextMenuButtonType.custom,
                        label: 'Highlight',
                    )
                );
             }
            buttonItems.addAll(editableTextState.contextMenuButtonItems..removeWhere((item) => item.type == ContextMenuButtonType.selectAll || item.type == ContextMenuButtonType.cut || item.type == ContextMenuButtonType.paste));
            
            return AdaptiveTextSelectionToolbar.buttonItems(
              anchors: editableTextState.contextMenuAnchors,
              buttonItems: buttonItems,
            );
          },
        ),
      ),
    );
  }
}
