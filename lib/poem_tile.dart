import 'package:flutter/material.dart';
import 'poem.dart';
import 'app_theme.dart';
import 'app_state.dart';

/// A tappable row representing one poem inside a chapter's or search list —
/// shows the poem's opening line, optional index badge, and bookmark status.
class PoemTile extends StatelessWidget {
  final Poem poem;
  final VoidCallback onTap;
  final int? indexNumber;
  final String? badgeText;
  final String? matchedLine;

  const PoemTile({
    super.key,
    required this.poem,
    required this.onTap,
    this.indexNumber,
    this.badgeText,
    this.matchedLine,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (indexNumber != null) ...[
                  Container(
                    width: 34,
                    height: 34,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '$indexNumber',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (poem.subtitle != null || badgeText != null) ...[
                        Row(
                          children: [
                            if (badgeText != null)
                              Container(
                                margin: const EdgeInsets.only(left: 8),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  badgeText!,
                                  style: const TextStyle(
                                    fontFamily: kNastaleeqFont,
                                    fontSize: 13,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            if (poem.subtitle != null)
                              Flexible(
                                child: Text(
                                  poem.subtitle!,
                                  style: const TextStyle(
                                    fontFamily: kNastaleeqFont,
                                    fontSize: 14,
                                    color: AppColors.primary,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 6),
                      ],
                      Text(
                        poem.preview,
                        style: const TextStyle(
                          fontFamily: kNastaleeqFont,
                          fontSize: 22,
                          color: AppColors.ink,
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (matchedLine != null && matchedLine != poem.preview) ...[
                        const SizedBox(height: 6),
                        Text(
                          matchedLine!,
                          style: const TextStyle(
                            fontFamily: kNastaleeqFont,
                            fontSize: 16,
                            color: AppColors.primary,
                            height: 1.5,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          if (poem.id != 'foreword_1') ...[
                            Icon(
                              Icons.format_list_bulleted,
                              size: 14,
                              color: AppColors.inkSoft.withValues(alpha: 0.6),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${poem.verses.length} اشعار',
                              style: const TextStyle(
                                fontFamily: kNastaleeqFont,
                                fontSize: 14,
                                color: AppColors.inkSoft,
                              ),
                            ),
                          ],
                          const Spacer(),
                          ListenableBuilder(
                            listenable: AppState.instance,
                            builder: (context, _) {
                              if (!AppState.instance.isBookmarked(poem.id)) {
                                return const SizedBox.shrink();
                              }
                              return const Icon(
                                Icons.bookmark_rounded,
                                size: 16,
                                color: AppColors.primary,
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.06),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new,
                    color: AppColors.primary,
                    size: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
