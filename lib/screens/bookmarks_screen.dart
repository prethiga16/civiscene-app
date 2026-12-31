import 'package:flutter/material.dart';
import '../services/bookmark_service.dart';
import '../theme/app_theme.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  IconData _iconForType(String type) {
    switch (type) {
      case 'Right':
        return Icons.gavel_rounded;
      case 'Duty':
        return Icons.handshake_rounded;
      case 'Service':
        return Icons.account_balance_rounded;
      case 'Scenario':
        return Icons.theater_comedy_rounded;
      default:
        return Icons.bookmark_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Saved Bookmarks')),
      body: ListenableBuilder(
        listenable: BookmarkService.instance,
        builder: (context, _) {
          final items = BookmarkService.instance.items;
          if (items.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppTheme.softOrange,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Icon(
                        Icons.bookmark_border_rounded,
                        size: 48,
                        color: AppTheme.deepOrange,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text('No bookmarks yet', style: textTheme.titleLarge),
                    const SizedBox(height: 6),
                    Text(
                      'Tap the bookmark icon on any right, duty, service, or scenario to save it here.',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: items.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = items[index];
              return Card(
                child: ListTile(
                  leading: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppTheme.softOrange,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      _iconForType(item.type),
                      color: AppTheme.deepOrange,
                    ),
                  ),
                  title: Text(item.title, style: textTheme.titleMedium),
                  subtitle: Text(
                    '${item.type} • ${item.subtitle}',
                    style: textTheme.bodySmall?.copyWith(
                      color: AppTheme.textMuted,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(
                      Icons.bookmark_remove_rounded,
                      color: AppTheme.deepOrange,
                    ),
                    tooltip: 'Remove bookmark',
                    onPressed: () => BookmarkService.instance.remove(item.id),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
