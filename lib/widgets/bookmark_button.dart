import 'package:flutter/material.dart';
import '../services/bookmark_service.dart';
import '../theme/app_theme.dart';

class BookmarkButton extends StatelessWidget {
  final BookmarkItem item;

  const BookmarkButton({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: BookmarkService.instance,
      builder: (context, _) {
        final saved = BookmarkService.instance.isBookmarked(item.id);
        return IconButton(
          icon: Icon(
            saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
            color: saved ? AppTheme.deepOrange : AppTheme.textMuted,
          ),
          tooltip: saved ? 'Remove bookmark' : 'Save bookmark',
          onPressed: () {
            BookmarkService.instance.toggle(item);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  saved ? 'Removed from bookmarks' : 'Saved to bookmarks',
                ),
                behavior: SnackBarBehavior.floating,
                duration: const Duration(milliseconds: 1200),
              ),
            );
          },
        );
      },
    );
  }
}
