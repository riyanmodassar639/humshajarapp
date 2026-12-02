import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Shared persistent state for bookmarks, preferred reading font size,
/// and the last opened poem. Safely falls back to in-memory defaults
/// when storage is unavailable (such as widget tests).
class AppState extends ChangeNotifier {
  AppState._();
  static final AppState instance = AppState._();

  static const _kBookmarksKey = 'hum_shajar_bookmarks';
  static const _kFontSizeKey = 'hum_shajar_font_size';
  static const _kLastChapterIdKey = 'hum_shajar_last_chapter_id';
  static const _kLastPoemIdKey = 'hum_shajar_last_poem_id';

  final Set<String> _bookmarkedIds = <String>{};
  double _readingFontSize = 26;
  String? _lastChapterId;
  String? _lastPoemId;
  bool _initialized = false;

  Set<String> get bookmarkedIds => Set.unmodifiable(_bookmarkedIds);
  double get readingFontSize => _readingFontSize;
  String? get lastChapterId => _lastChapterId;
  String? get lastPoemId => _lastPoemId;

  bool isBookmarked(String poemId) => _bookmarkedIds.contains(poemId);

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedBookmarks = prefs.getStringList(_kBookmarksKey);
      if (savedBookmarks != null) {
        _bookmarkedIds
          ..clear()
          ..addAll(savedBookmarks);
      }
      final savedFont = prefs.getDouble(_kFontSizeKey);
      if (savedFont != null) {
        _readingFontSize = savedFont.clamp(18.0, 40.0);
      }
      _lastChapterId = prefs.getString(_kLastChapterIdKey);
      _lastPoemId = prefs.getString(_kLastPoemIdKey);
      notifyListeners();
    } catch (_) {
      // Safe fallback in tests or restricted environments.
    }
  }

  Future<void> toggleBookmark(String poemId) async {
    if (_bookmarkedIds.contains(poemId)) {
      _bookmarkedIds.remove(poemId);
    } else {
      _bookmarkedIds.add(poemId);
    }
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_kBookmarksKey, _bookmarkedIds.toList());
    } catch (_) {}
  }

  Future<void> setReadingFontSize(double size) async {
    final clamped = size.clamp(18.0, 40.0);
    if (clamped == _readingFontSize) return;
    _readingFontSize = clamped;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble(_kFontSizeKey, clamped);
    } catch (_) {}
  }

  Future<void> recordLastRead({
    required String chapterId,
    required String poemId,
  }) async {
    if (_lastChapterId == chapterId && _lastPoemId == poemId) return;
    _lastChapterId = chapterId;
    _lastPoemId = poemId;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kLastChapterIdKey, chapterId);
      await prefs.setString(_kLastPoemIdKey, poemId);
    } catch (_) {}
  }
}
