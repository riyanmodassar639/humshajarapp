import 'dart:math';
import 'package:flutter/material.dart';
import 'book_data.dart';
import 'poem.dart';
import 'app_theme.dart';
import 'app_state.dart';
import 'poem_tile.dart';
import 'poem_screen.dart';

/// Search, bookmarks, resume reading, and featured couplet discovery screen.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

enum _SearchFilter { all, bookmarks, naatSalam, ghazal }

typedef _IndexedPoem = ({
  Chapter chapter,
  Poem poem,
  int poemIndex,
  String? matchedLine,
});

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  final Random _random = Random();
  String _query = '';
  _SearchFilter _filter = _SearchFilter.all;
  late ({Chapter chapter, Poem poem, int poemIndex, List<String> couplet})
      _featured;

  @override
  void initState() {
    super.initState();
    _featured = _pickRandomCouplet();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  ({Chapter chapter, Poem poem, int poemIndex, List<String> couplet})
      _pickRandomCouplet() {
    final ghazalChapter = bookChapters.last;
    final pIndex = _random.nextInt(ghazalChapter.poems.length);
    final poem = ghazalChapter.poems[pIndex];
    final vIndex = _random.nextInt(poem.verses.length);
    return (
      chapter: ghazalChapter,
      poem: poem,
      poemIndex: pIndex,
      couplet: poem.verses[vIndex],
    );
  }

  ({Chapter chapter, Poem poem, int poemIndex})? _findPoem(
    String chapterId,
    String poemId,
  ) {
    for (final c in bookChapters) {
      if (c.id != chapterId) continue;
      for (int i = 0; i < c.poems.length; i++) {
        if (c.poems[i].id == poemId) {
          return (chapter: c, poem: c.poems[i], poemIndex: i);
        }
      }
    }
    return null;
  }

  List<_IndexedPoem> _buildResults(Set<String> bookmarks) {
    final q = _query.trim();
    final results = <_IndexedPoem>[];

    for (final chapter in bookChapters) {
      if (_filter == _SearchFilter.naatSalam && chapter.id != 'naat_salam') {
        continue;
      }
      if (_filter == _SearchFilter.ghazal && chapter.id != 'ghazal') {
        continue;
      }

      for (int i = 0; i < chapter.poems.length; i++) {
        final poem = chapter.poems[i];
        if (_filter == _SearchFilter.bookmarks && !bookmarks.contains(poem.id)) {
          continue;
        }

        if (q.isEmpty) {
          results.add((
            chapter: chapter,
            poem: poem,
            poemIndex: i,
            matchedLine: null,
          ));
          continue;
        }

        String? matched;
        if (poem.title.contains(q) ||
            (poem.subtitle?.contains(q) ?? false)) {
          matched = poem.preview;
        } else {
          for (final verse in poem.verses) {
            for (final line in verse) {
              if (line.contains(q)) {
                matched = line;
                break;
              }
            }
            if (matched != null) break;
          }
        }

        if (matched != null) {
          results.add((
            chapter: chapter,
            poem: poem,
            poemIndex: i,
            matchedLine: matched,
          ));
        }
      }
    }

    return results;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        bottom: false,
        child: ListenableBuilder(
          listenable: AppState.instance,
          builder: (context, _) {
            final appState = AppState.instance;
            final bookmarks = appState.bookmarkedIds;
            final hasActiveSearch =
                _query.trim().isNotEmpty || _filter != _SearchFilter.all;
            final results =
                hasActiveSearch ? _buildResults(bookmarks) : <_IndexedPoem>[];
            final lastRead = (appState.lastChapterId != null &&
                    appState.lastPoemId != null)
                ? _findPoem(appState.lastChapterId!, appState.lastPoemId!)
                : null;
            final bookmarkedPoems = <_IndexedPoem>[];
            if (!hasActiveSearch && bookmarks.isNotEmpty) {
              for (final c in bookChapters) {
                for (int i = 0; i < c.poems.length; i++) {
                  if (bookmarks.contains(c.poems[i].id)) {
                    bookmarkedPoems.add((
                      chapter: c,
                      poem: c.poems[i],
                      poemIndex: i,
                      matchedLine: null,
                    ));
                  }
                }
              }
            }

            return CustomScrollView(
              slivers: [
                const SliverAppBar(
                  backgroundColor: AppColors.cream,
                  surfaceTintColor: Colors.transparent,
                  scrolledUnderElevation: 0,
                  elevation: 0,
                  pinned: true,
                  centerTitle: true,
                  title: Text(
                    'تلاش اور پسندیدہ',
                    style: TextStyle(
                      fontFamily: kNastaleeqFont,
                      color: AppColors.primary,
                      fontSize: 24,
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                    child: Column(
                      children: [
                        TextField(
                          controller: _controller,
                          onChanged: (v) => setState(() => _query = v),
                          style: const TextStyle(
                            fontFamily: kNastaleeqFont,
                            fontSize: 18,
                            color: AppColors.ink,
                          ),
                          decoration: InputDecoration(
                            hintText: 'لفظ، مصرع یا غزل تلاش کریں...',
                            hintStyle: const TextStyle(
                              fontFamily: kNastaleeqFont,
                              fontSize: 16,
                              color: AppColors.inkSoft,
                            ),
                            prefixIcon: const Icon(
                              Icons.search_rounded,
                              color: AppColors.primary,
                            ),
                            suffixIcon: _query.isNotEmpty
                                ? IconButton(
                                    onPressed: () {
                                      _controller.clear();
                                      setState(() => _query = '');
                                    },
                                    icon: const Icon(
                                      Icons.close_rounded,
                                      size: 18,
                                      color: AppColors.inkSoft,
                                    ),
                                  )
                                : null,
                            filled: true,
                            fillColor: AppColors.card,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide:
                                  const BorderSide(color: AppColors.border),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide:
                                  const BorderSide(color: AppColors.border),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide:
                                  const BorderSide(color: AppColors.primary),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              _FilterPill(
                                label: 'سب',
                                selected: _filter == _SearchFilter.all,
                                onTap: () => setState(
                                    () => _filter = _SearchFilter.all),
                              ),
                              const SizedBox(width: 8),
                              _FilterPill(
                                label: 'پسندیدہ (${bookmarks.length})',
                                selected: _filter == _SearchFilter.bookmarks,
                                onTap: () => setState(
                                    () => _filter = _SearchFilter.bookmarks),
                              ),
                              const SizedBox(width: 8),
                              _FilterPill(
                                label: 'غزل',
                                selected: _filter == _SearchFilter.ghazal,
                                onTap: () => setState(
                                    () => _filter = _SearchFilter.ghazal),
                              ),
                              const SizedBox(width: 8),
                              _FilterPill(
                                label: 'نعت و سلام',
                                selected: _filter == _SearchFilter.naatSalam,
                                onTap: () => setState(
                                    () => _filter = _SearchFilter.naatSalam),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (hasActiveSearch) ...[
                  if (results.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32),
                          child: Text(
                            _filter == _SearchFilter.bookmarks &&
                                    _query.trim().isEmpty
                                ? 'ابھی کوئی کلام پسندیدہ میں محفوظ نہیں کیا گیا'
                                : 'اس تلاش کے مطابق کوئی کلام نہیں ملا',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: kNastaleeqFont,
                              fontSize: 20,
                              color: AppColors.inkSoft,
                            ),
                          ),
                        ),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final item = results[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: PoemTile(
                                poem: item.poem,
                                badgeText: item.chapter.titleUrdu,
                                matchedLine: item.matchedLine,
                                onTap: () => openPoemScreen(
                                  context,
                                  poem: item.poem,
                                  chapterTitle: item.chapter.titleUrdu,
                                  chapter: item.chapter,
                                  poemIndex: item.poemIndex,
                                ),
                              ),
                            );
                          },
                          childCount: results.length,
                        ),
                      ),
                    ),
                ] else ...[
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        if (lastRead != null) ...[
                          _QuickActionCard(
                            label: 'آخری مطالعہ جاری رکھیں',
                            title: lastRead.poem.preview,
                            icon: Icons.history_rounded,
                            onTap: () => openPoemScreen(
                              context,
                              poem: lastRead.poem,
                              chapterTitle: lastRead.chapter.titleUrdu,
                              chapter: lastRead.chapter,
                              poemIndex: lastRead.poemIndex,
                            ),
                          ),
                          const SizedBox(height: 14),
                        ],
                        _FeaturedCoupletCard(
                          couplet: _featured.couplet,
                          onOpenPoem: () => openPoemScreen(
                            context,
                            poem: _featured.poem,
                            chapterTitle: _featured.chapter.titleUrdu,
                            chapter: _featured.chapter,
                            poemIndex: _featured.poemIndex,
                          ),
                          onShuffle: () => setState(
                            () => _featured = _pickRandomCouplet(),
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'پسندیدہ کلام',
                          style: TextStyle(
                            fontFamily: kNastaleeqFont,
                            fontSize: 22,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 10),
                        if (bookmarkedPoems.isEmpty)
                          Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: AppColors.card,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: const Text(
                              'کسی بھی غزل، نعت یا سلام کو پڑھتے ہوئے اوپر موجود بُک مارک آئیکن دبائیں تو وہ یہاں محفوظ ہو جائے گا۔',
                              style: TextStyle(
                                fontFamily: kNastaleeqFont,
                                fontSize: 16,
                                height: 1.8,
                                color: AppColors.inkSoft,
                              ),
                            ),
                          )
                        else
                          for (final item in bookmarkedPoems)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: PoemTile(
                                poem: item.poem,
                                badgeText: item.chapter.titleUrdu,
                                onTap: () => openPoemScreen(
                                  context,
                                  poem: item.poem,
                                  chapterTitle: item.chapter.titleUrdu,
                                  chapter: item.chapter,
                                  poemIndex: item.poemIndex,
                                ),
                              ),
                            ),
                      ]),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primary : AppColors.card,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontFamily: kNastaleeqFont,
              fontSize: 16,
              color: selected ? AppColors.card : AppColors.inkSoft,
            ),
          ),
        ),
      ),
    );
  }
}

class _FeaturedCoupletCard extends StatelessWidget {
  final List<String> couplet;
  final VoidCallback onOpenPoem;
  final VoidCallback onShuffle;

  const _FeaturedCoupletCard({
    required this.couplet,
    required this.onOpenPoem,
    required this.onShuffle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.auto_awesome_outlined,
                color: AppColors.primary,
                size: 18,
              ),
              const SizedBox(width: 8),
              const Text(
                'منتخب شعر',
                style: TextStyle(
                  fontFamily: kNastaleeqFont,
                  fontSize: 18,
                  color: AppColors.primary,
                ),
              ),
              const Spacer(),
              IconButton(
                tooltip: 'نیا شعر دیکھیں',
                visualDensity: VisualDensity.compact,
                onPressed: onShuffle,
                icon: const Icon(
                  Icons.refresh_rounded,
                  size: 18,
                  color: AppColors.inkSoft,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          InkWell(
            onTap: onOpenPoem,
            borderRadius: BorderRadius.circular(10),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
              child: Column(
                children: [
                  for (final line in couplet)
                    Text(
                      line,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: kNastaleeqFont,
                        fontSize: 22,
                        height: 1.9,
                        color: AppColors.ink,
                      ),
                    ),
                  const SizedBox(height: 10),
                  const Text(
                    'مکمل غزل پڑھیں ←',
                    style: TextStyle(
                      fontFamily: kNastaleeqFont,
                      fontSize: 15,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final String label;
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.label,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: AppColors.primary, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        fontFamily: kNastaleeqFont,
                        fontSize: 14,
                        height: 1.5,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: kNastaleeqFont,
                        fontSize: 19,
                        height: 1.5,
                        color: AppColors.ink,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_back_ios_new,
                size: 16,
                color: AppColors.inkSoft,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
