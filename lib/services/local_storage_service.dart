import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CivicNote {
  final String id;
  final String title;
  final String content;
  final String updatedAt;

  const CivicNote({
    required this.id,
    required this.title,
    required this.content,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'content': content,
        'updatedAt': updatedAt,
      };

  factory CivicNote.fromJson(Map<String, dynamic> json) => CivicNote(
        id: json['id'] as String,
        title: json['title'] as String,
        content: json['content'] as String,
        updatedAt: json['updatedAt'] as String,
      );
}

/// Persistent local storage for personal notes & learning progress.
/// All educational content in Civiscene is bundled offline in lib/data & lib/screens.
/// Ready to plug in Firebase Firestore once google-services.json / firebase_options.dart
/// is configured.
class LocalStorageService extends ChangeNotifier {
  LocalStorageService._();

  static final LocalStorageService instance = LocalStorageService._();

  static const String _keyNotes = 'civiscene_notes_v1';
  static const String _keyProgress = 'civiscene_progress_v1';

  final List<CivicNote> _notes = [];
  final Map<String, double> _progress = {
    'Civic Rights': 0.65,
    'Civic Duties': 0.50,
    'Government Services': 0.40,
    'Scenarios': 0.30,
  };
  bool _loaded = false;

  List<CivicNote> get notes => List.unmodifiable(_notes);
  Map<String, double> get progress => Map.unmodifiable(_progress);

  /// Set to true once Firebase.initializeApp() is configured.
  bool get isFirebaseConfigured => false;

  Future<void> init() async {
    if (_loaded) return;
    _loaded = true;
    final prefs = await SharedPreferences.getInstance();

    final rawNotes = prefs.getStringList(_keyNotes) ?? const [];
    _notes
      ..clear()
      ..addAll(
        rawNotes.map(
          (e) => CivicNote.fromJson(jsonDecode(e) as Map<String, dynamic>),
        ),
      );

    final rawProgress = prefs.getString(_keyProgress);
    if (rawProgress != null) {
      final decoded = jsonDecode(rawProgress) as Map<String, dynamic>;
      for (final entry in decoded.entries) {
        _progress[entry.key] = (entry.value as num).toDouble();
      }
    }
    notifyListeners();
  }

  Future<void> addNote({
    required String title,
    required String content,
  }) async {
    final now = DateTime.now();
    final formatted =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    _notes.insert(
      0,
      CivicNote(
        id: now.microsecondsSinceEpoch.toString(),
        title: title.trim(),
        content: content.trim(),
        updatedAt: formatted,
      ),
    );
    notifyListeners();
    await _persistNotes();
  }

  Future<void> deleteNote(String id) async {
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
    await _persistNotes();
  }

  Future<void> setProgress(String category, double value) async {
    _progress[category] = value.clamp(0.0, 1.0);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyProgress, jsonEncode(_progress));
  }

  Future<void> _persistNotes() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _keyNotes,
      _notes.map((n) => jsonEncode(n.toJson())).toList(),
    );
  }
}
