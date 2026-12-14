import 'package:core_kit/core_kit.dart';
import 'package:ten_ms_notice_board/config/theme/notice_palette.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/cubit/notice_state.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/widgets/notice_copy.dart';
import 'package:material_ui/material_ui.dart';

class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    required this.selected,
    required this.unreadCount,
    required this.copy,
    required this.onSelected,
    super.key,
  });

  final NoticeFilter selected;
  final int unreadCount;
  final NoticeCopy copy;
  final ValueChanged<NoticeFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final chips = <(NoticeFilter, String, int?)>[
      (NoticeFilter.all, copy.all, null),
      (NoticeFilter.unread, copy.unread, unreadCount),
      (NoticeFilter.exams, copy.exams, null),
      (NoticeFilter.classes, copy.classes, null),
    ];

    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: [
        for (final (filter, label, count) in chips)
          _NoticeChip(
            label: label,
            count: count,
            selected: selected == filter,
            onTap: () => onSelected(filter),
          ),
      ],
    );
  }
}

class _NoticeChip extends StatelessWidget {
  const _NoticeChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.count,
  });

  final String label;
  final int? count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.noticePalette;
    final background = selected ? palette.brand : palette.card;
    final foreground = selected ? palette.onBrand : palette.ink;

    return Material(
      color: background,
      shape: StadiumBorder(
        side: BorderSide(color: selected ? palette.brand : palette.line),
      ),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CkText(
                text: label,
                fontSize: 13,
                fontWeight: FontWeight.w600,
                textColor: foreground,
              ),
              if (count != null) ...[
                6.width,
                _CountBadge(count: count!, selected: selected),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count, required this.selected});

  final int count;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final palette = context.noticePalette;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: selected ? palette.onBrand : palette.wash,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: CkText(
        text: '$count',
        fontSize: 11,
        fontWeight: FontWeight.w700,
        textColor: palette.brand,
      ),
    );
  }
}
