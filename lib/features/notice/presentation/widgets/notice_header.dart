import 'package:core_kit/core_kit.dart';
import 'package:ten_ms_notice_board/config/theme/notice_palette.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/cubit/notice_state.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/widgets/notice_copy.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/widgets/notice_filter_bar.dart';
import 'package:material_ui/material_ui.dart';

class NoticeHeader extends StatelessWidget {
  const NoticeHeader({
    required this.copy,
    required this.unreadCount,
    required this.filter,
    required this.showFilters,
    required this.showMarkAll,
    required this.markAllEnabled,
    required this.failArmed,
    required this.showTools,
    required this.isDark,
    required this.onFilter,
    required this.onLanguage,
    required this.onTheme,
    required this.onArm,
    required this.onMarkAll,
    super.key,
  });

  final NoticeCopy copy;
  final int unreadCount;
  final NoticeFilter filter;
  final bool showFilters;
  final bool showMarkAll;
  final bool markAllEnabled;
  final bool failArmed;
  final bool showTools;
  final bool isDark;
  final ValueChanged<NoticeFilter> onFilter;
  final VoidCallback onLanguage;
  final VoidCallback onTheme;
  final VoidCallback onArm;
  final VoidCallback onMarkAll;

  @override
  Widget build(BuildContext context) {
    final palette = context.noticePalette;

    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 8.h, 12.w, 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: CkText(
                  text: copy.boardTitle,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  textColor: palette.ink,
                  textAlign: TextAlign.left,
                ),
              ),
              if (showTools)
                _BoardMenu(
                  copy: copy,
                  failArmed: failArmed,
                  isDark: isDark,
                  onLanguage: onLanguage,
                  onTheme: onTheme,
                  onArm: onArm,
                ),
              if (showMarkAll)
                TextButton(
                  onPressed: markAllEnabled ? onMarkAll : null,
                  style: TextButton.styleFrom(
                    foregroundColor: markAllEnabled
                        ? palette.brand
                        : palette.muted,
                    backgroundColor: Colors.transparent,
                  ),
                  child: CkText(
                    text: copy.markAllRead,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    textColor: markAllEnabled ? palette.brand : palette.muted,
                  ),
                ),
            ],
          ),
          if (showFilters) ...[
            8.height,
            NoticeFilterBar(
              selected: filter,
              unreadCount: unreadCount,
              copy: copy,
              onSelected: onFilter,
            ),
          ],
        ],
      ),
    );
  }
}

class _BoardMenu extends StatelessWidget {
  const _BoardMenu({
    required this.copy,
    required this.failArmed,
    required this.isDark,
    required this.onLanguage,
    required this.onTheme,
    required this.onArm,
  });

  final NoticeCopy copy;
  final bool failArmed;
  final bool isDark;
  final VoidCallback onLanguage;
  final VoidCallback onTheme;
  final VoidCallback onArm;

  @override
  Widget build(BuildContext context) {
    final palette = context.noticePalette;

    return PopupMenuButton<String>(
      tooltip: copy.failNext,
      color: palette.card,
      icon: Icon(
        Icons.more_horiz,
        color: failArmed ? palette.danger : palette.muted,
        size: 22.w,
      ),
      onSelected: (value) {
        switch (value) {
          case 'language':
            onLanguage();
          case 'theme':
            onTheme();
          case 'fail':
            onArm();
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(value: 'language', child: Text(copy.languageLabel)),
        PopupMenuItem(
          value: 'theme',
          child: Text(isDark ? copy.lightMode : copy.darkMode),
        ),
        PopupMenuItem(
          value: 'fail',
          enabled: !failArmed,
          child: Text(copy.failNext),
        ),
      ],
    );
  }
}
