import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'poem.dart';
import 'app_theme.dart';
import 'app_state.dart';

/// Opens [PoemScreen] with a subtle fade transition.
Future<void> openPoemScreen(
  BuildContext context, {
  required Poem poem,
  required String chapterTitle,
  Chapter? chapter,
  int? poemIndex,
  bool replace = false,
}) {
  final route = PageRouteBuilder(
    transitionDuration: const Duration(milliseconds: 150),
    reverseTransitionDuration: const Duration(milliseconds: 150),
    pageBuilder: (_, __, ___) => PoemScreen(
      poem: poem,
      chapterTitle: chapterTitle,
      chapter: chapter,
      poemIndex: poemIndex,
    ),
    transitionsBuilder: (_, animation, __, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );
  if (replace) {
    return Navigator.of(context).pushReplacement(route);
  }
  return Navigator.of(context).push(route);
}

/// Full-screen reading view for a single poem — each couplet (sher) is
/// centered and spaced generously, in the Jameel Noori Nastaleeq font,
/// with A+/A- font controls, bookmarking, one-tap copy, and next/previous
/// navigation within the chapter.
class PoemScreen extends StatefulWidget {
  final Poem poem;
  final String chapterTitle;
  final Chapter? chapter;
  final int? poemIndex;

  const PoemScreen({
    super.key,
    required this.poem,
    required this.chapterTitle,
    this.chapter,
    this.poemIndex,
  });

  @override
  State<PoemScreen> createState() => _PoemScreenState();
}

class _PoemScreenState extends State<PoemScreen> {
  late double _fontSize;

  @override
  void initState() {
    super.initState();
    _fontSize = AppState.instance.readingFontSize;
    if (widget.chapter != null) {
      AppState.instance.recordLastRead(
        chapterId: widget.chapter!.id,
        poemId: widget.poem.id,
      );
    }
  }

  void _changeSize(double delta) {
    final next = (_fontSize + delta).clamp(18.0, 40.0);
    setState(() => _fontSize = next);
    AppState.instance.setReadingFontSize(next);
  }

  void _copyFullPoem() {
    final buffer = StringBuffer()..writeln(widget.poem.title)..writeln();
    for (final verse in widget.poem.verses) {
      for (final line in verse) {
        buffer.writeln(line);
      }
      buffer.writeln();
    }
    buffer.write('— حارث بلال (ہم شجر)');
    Clipboard.setData(ClipboardData(text: buffer.toString()));
    _showToast('مکمل کلام کاپی ہو گیا');
  }

  void _copyCouplet(List<String> lines) {
    final text = '${lines.join('\n')}\n\n— حارث بلال (ہم شجر)';
    Clipboard.setData(ClipboardData(text: text));
    _showToast('شعر کاپی ہو گیا');
  }

  void _showToast(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          content: Text(message),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final poem = widget.poem;
    final chapter = widget.chapter;
    final idx = widget.poemIndex;
    final isForeword = poem.id == 'foreword_1' || chapter?.id == 'foreword';
    final hasPrev = chapter != null && idx != null && idx > 0;
    final hasNext =
        chapter != null && idx != null && idx < chapter.poems.length - 1;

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
            iconTheme: const IconThemeData(color: AppColors.primary),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              tooltip: 'واپس',
              onPressed: () => Navigator.of(context).pop(),
            ),
            actions: [
              ListenableBuilder(
                listenable: AppState.instance,
                builder: (context, _) {
                  final saved = AppState.instance.isBookmarked(poem.id);
                  return IconButton(
                    tooltip: saved ? 'پسندیدہ سے ہٹائیں' : 'پسندیدہ میں محفوظ کریں',
                    onPressed: () {
                      AppState.instance.toggleBookmark(poem.id);
                      _showToast(
                        saved
                            ? 'پسندیدہ سے ہٹا دیا گیا'
                            : 'پسندیدہ میں محفوظ ہو گیا',
                      );
                    },
                    icon: Icon(
                      saved
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                    ),
                  );
                },
              ),
              if (!isForeword)
                IconButton(
                  tooltip: 'کلام کاپی کریں',
                  onPressed: _copyFullPoem,
                  icon: const Icon(Icons.copy_rounded, size: 20),
                ),
              IconButton(
                tooltip: 'چھوٹا حرف',
                onPressed: () => _changeSize(-2),
                icon: const Icon(Icons.text_decrease),
              ),
              IconButton(
                tooltip: 'بڑا حرف',
                onPressed: () => _changeSize(2),
                icon: const Icon(Icons.text_increase),
              ),
            ],
            title: Text(
              widget.chapterTitle,
              style: const TextStyle(
                fontFamily: kNastaleeqFont,
                color: AppColors.primary,
                fontSize: 20,
              ),
            ),
            centerTitle: true,
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 60),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                if (poem.subtitle != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      poem.subtitle!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: kNastaleeqFont,
                        fontSize: 16,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                Text(
                  poem.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: kNastaleeqFont,
                    fontSize: _fontSize + 4,
                    color: AppColors.primary,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 24),
                Center(
                  child: Container(
                    height: 1.5,
                    width: 64,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                for (int i = 0; i < poem.verses.length; i++) ...[
                  _VerseBlock(
                    lines: poem.verses[i],
                    fontSize: _fontSize,
                    onTap: isForeword ? null : () => _copyCouplet(poem.verses[i]),
                  ),
                  if (i != poem.verses.length - 1) const SizedBox(height: 28),
                ],
                if (poem.closingSignature != null) ...[
                  const SizedBox(height: 48),
                  Text(
                    poem.closingSignature!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: kNastaleeqFont,
                      fontSize: _fontSize * 0.7,
                      color: AppColors.inkSoft,
                    ),
                  ),
                ],
                if (!isForeword) ...[
                  const SizedBox(height: 36),
                  Center(
                    child: Text(
                      'کسی بھی شعر کو کاپی کرنے کے لیے اس پر ٹیپ کریں',
                      style: TextStyle(
                        fontFamily: kNastaleeqFont,
                        fontSize: 14,
                        color: AppColors.inkSoft.withValues(alpha: 0.75),
                      ),
                    ),
                  ),
                ],
                if (hasPrev || hasNext) ...[
                  const SizedBox(height: 28),
                  const Divider(height: 1),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      if (hasPrev)
                        Expanded(
                          child: _NavPoemButton(
                            label: 'پچھلا کلام',
                            icon: Icons.arrow_forward_ios_rounded,
                            isNext: false,
                            onTap: () => openPoemScreen(
                              context,
                              poem: chapter.poems[idx - 1],
                              chapterTitle: widget.chapterTitle,
                              chapter: chapter,
                              poemIndex: idx - 1,
                              replace: true,
                            ),
                          ),
                        )
                      else
                        const Spacer(),
                      if (hasPrev && hasNext) const SizedBox(width: 12),
                      if (hasNext)
                        Expanded(
                          child: _NavPoemButton(
                            label: 'اگلا کلام',
                            icon: Icons.arrow_back_ios_new_rounded,
                            isNext: true,
                            onTap: () => openPoemScreen(
                              context,
                              poem: chapter.poems[idx + 1],
                              chapterTitle: widget.chapterTitle,
                              chapter: chapter,
                              poemIndex: idx + 1,
                              replace: true,
                            ),
                          ),
                        )
                      else
                        const Spacer(),
                    ],
                  ),
                ],
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

/// Renders one couplet — one or two misras (lines), each centered,
/// tappable to copy the couplet cleanly.
class _VerseBlock extends StatelessWidget {
  final List<String> lines;
  final double fontSize;
  final VoidCallback? onTap;

  const _VerseBlock({
    required this.lines,
    required this.fontSize,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Column(
        children: [
          for (final line in lines)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                line,
                textAlign: TextAlign.center,
                style: AppTheme.verseText.copyWith(
                  fontSize: fontSize,
                  height: 1.9,
                ),
              ),
            ),
        ],
      ),
    );

    if (onTap == null) return content;

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: content,
      ),
    );
  }
}

class _NavPoemButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isNext;
  final VoidCallback onTap;

  const _NavPoemButton({
    required this.label,
    required this.icon,
    required this.isNext,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.cream,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!isNext) ...[
                Icon(icon, size: 15, color: AppColors.primary),
                const SizedBox(width: 8),
              ],
              Text(
                label,
                style: const TextStyle(
                  fontFamily: kNastaleeqFont,
                  fontSize: 18,
                  color: AppColors.primary,
                ),
              ),
              if (isNext) ...[
                const SizedBox(width: 8),
                Icon(icon, size: 15, color: AppColors.primary),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
