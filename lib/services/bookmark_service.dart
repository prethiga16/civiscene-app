import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BookmarkItem {
  final String id;
  final String title;
  final String type; // Right, Duty, Service, Scenario
  final String subtitle;

  const BookmarkItem({
    required this.id,
    required this.title,
    required this.type,
    required this.subtitle,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'type': type,
        'subtitle': subtitle,
      };

  factory BookmarkItem.fromJson(Map<String, dynamic> json) => BookmarkItem(
        id: json['id'] as String,
        title: json['title'] as String,
        type: json['type'] as String,
        subtitle: json['subtitle'] as String,
      );
}

class BookmarkService extends ChangeNotifier {
  BookmarkService._();

  static final BookmarkService instance = BookmarkService._();
  static const String _storageKey = 'civiscene_bookmarks_v1';

  final List<BookmarkItem> _items = [];
  bool _loaded = false;

  List<BookmarkItem> get items => List.unmodifiable(_items);

  Future<void> init() async {
    if (_loaded) return;
    _loaded = true;
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_storageKey) ?? const [];
    _items
      ..clear()
      ..addAll(
        raw.map((e) => BookmarkItem.fromJson(jsonDecode(e) as Map<String, dynamic>)),
      );
    notifyListeners();
  }

  bool isBookmarked(String id) => _items.any((item) => item.id == id);

  Future<void> toggle(BookmarkItem item) async {
    final index = _items.indexWhere((e) => e.id == item.id);
    if (index >= 0) {
      _items.removeAt(index);
    } else {
      _items.insert(0, item);
    }
    notifyListeners();
    await _persist();
  }

  Future<void> remove(String id) async {
    _items.removeWhere((e) => e.id == id);
    notifyListeners();
    await _persist();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = _items.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(_storageKey, encoded);
  }
}
