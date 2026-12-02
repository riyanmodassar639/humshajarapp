import 'package:flutter/material.dart';
import 'poem.dart';
import 'app_theme.dart';
import 'poem_tile.dart';
import 'poem_screen.dart';

/// Lists every poem that belongs to one chapter/section (e.g. all the
/// ghazals, or the naats & salam), with clean numbering and search filter
/// for longer sections like Ghazals.
class ChapterScreen extends StatefulWidget {
  final Chapter chapter;

  const ChapterScreen({super.key, required this.chapter});

  @override
  State<ChapterScreen> createState() => _ChapterScreenState();
}

class _ChapterScreenState extends State<ChapterScreen> {
  final TextEditingController _filterController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _filterController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final poems = widget.chapter.poems;
    final trimmed = _query.trim();
    final filtered = <({Poem poem, int index, String? matchedLine})>[];

    for (int i = 0; i < poems.length; i++) {
      final p = poems[i];
      if (trimmed.isEmpty) {
        filtered.add((poem: p, index: i, matchedLine: null));
      } else {
        String? matched;
        if (p.title.contains(trimmed) ||
            (p.subtitle?.contains(trimmed) ?? false)) {
          matched = p.preview;
        } else {
          for (final verse in p.verses) {
            for (final line in verse) {
              if (line.contains(trimmed)) {
                matched = line;
                break;
              }
            }
            if (matched != null) break;
          }
        }
        if (matched != null) {
          filtered.add((poem: p, index: i, matchedLine: matched));
        }
      }
    }

    return Scaffold(
      backgroundColor: AppColors.paper,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: AppColors.paper,
            surfaceTintColor: Colors.transparent,
            scrolledUnderElevation: 0,
            elevation: 0,
            pinned: true,
            expandedHeight: 180,
            iconTheme: const IconThemeData(color: AppColors.primary),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              tooltip: 'Back',
              onPressed: () => Navigator.of(context).pop(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              titlePadding: const EdgeInsets.only(bottom: 16),
              title: Text(
                widget.chapter.titleUrdu,
                style: const TextStyle(
                  fontFamily: kNastaleeqFont,
                  color: AppColors.primary,
                  fontSize: 28,
                ),
              ),
              background: Center(
                child: Icon(
                  Icons.auto_stories_rounded,
                  size: 72,
                  color: AppColors.primary.withValues(alpha: 0.25),
                ),
              ),
            ),
          ),
          if (poems.length > 5)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: TextField(
                  controller: _filterController,
                  onChanged: (v) => setState(() => _query = v),
                  style: const TextStyle(
                    fontFamily: kNastaleeqFont,
                    fontSize: 18,
                    color: AppColors.ink,
                  ),
                  decoration: InputDecoration(
                    hintText: 'اس حصے میں تلاش کریں...',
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
                              _filterController.clear();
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
                    fillColor: AppColors.cream,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.border),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.border),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.primary),
                    ),
                  ),
                ),
              ),
            ),
          if (filtered.isEmpty)
            const SliverFillRemaining(
              child: Center(
                child: Text(
                  'کوئی کلام نہیں ملا',
                  style: TextStyle(
                    fontFamily: kNastaleeqFont,
                    fontSize: 20,
                    color: AppColors.inkSoft,
                  ),
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final item = filtered[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: PoemTile(
                        poem: item.poem,
                        indexNumber: poems.length > 3 ? item.index + 1 : null,
                        matchedLine: item.matchedLine,
                        onTap: () => openPoemScreen(
                          context,
                          poem: item.poem,
                          chapterTitle: widget.chapter.titleUrdu,
                          chapter: widget.chapter,
                          poemIndex: item.index,
                        ),
                      ),
                    );
                  },
                  childCount: filtered.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
