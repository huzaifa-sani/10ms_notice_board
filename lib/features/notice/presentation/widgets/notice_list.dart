import 'package:core_kit/core_kit.dart';
import 'package:ten_ms_notice_board/config/theme/notice_palette.dart';
import 'package:ten_ms_notice_board/features/notice/domain/entities/notice.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/cubit/notice_state.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/widgets/notice_card.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/widgets/notice_copy.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/widgets/notice_status_view.dart';
import 'package:material_ui/material_ui.dart';

class NoticeList extends StatelessWidget {
  const NoticeList({
    required this.notices,
    required this.language,
    required this.expandedId,
    required this.onOpen,
    required this.onSwipe,
    required this.onRefresh,
    this.emptyTitle,
    this.emptyMessage,
    this.emptyIcon = Icons.mark_email_read_outlined,
    this.bottomPadding = 0,
    super.key,
  });

  final List<Notice> notices;
  final NoticeLanguage language;
  final String? expandedId;
  final ValueChanged<String> onOpen;
  final void Function(String id, bool asRead) onSwipe;
  final Future<void> Function() onRefresh;
  final String? emptyTitle;
  final String? emptyMessage;
  final IconData emptyIcon;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    final copy = NoticeCopy(language);
    final palette = context.noticePalette;

    return RefreshIndicator(
      color: palette.brand,
      onRefresh: onRefresh,
      child: notices.isEmpty
          ? LayoutBuilder(
              builder: (context, constraints) {
                return ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    SizedBox(
                      height: constraints.maxHeight,
                      child: Center(
                        child: NoticeStatusView(
                          icon: emptyIcon,
                          iconColor: palette.brand,
                          discColor: palette.wash,
                          title: emptyTitle ?? copy.caughtUpTitle,
                          message: emptyMessage ?? copy.caughtUpMessage,
                        ),
                      ),
                    ),
                  ],
                );
              },
            )
          : ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                20.w,
                8.h,
                20.w,
                24.h + bottomPadding.h,
              ),
              itemCount: notices.length,
              itemBuilder: (context, index) {
                final notice = notices[index];
                final expanded = expandedId == notice.id;
                return NoticeCard(
                  id: notice.id,
                  title: copy.titleOf(notice),
                  meta:
                      '${copy.ago(notice.publishedAt)} · ${copy.categoryOf(notice.category)}',
                  body: copy.bodyOf(notice),
                  icon: _icon(notice.category),
                  isRead: notice.isRead,
                  isExpanded: expanded,
                  badge: notice.isRead ? null : copy.fresh,
                  attachmentLabel: notice.link == null ? null : copy.attachment,
                  readLabel: copy.markRead,
                  unreadLabel: copy.markUnread,
                  onTap: () => onOpen(notice.id),
                  onSwipe: (asRead) => onSwipe(notice.id, asRead),
                );
              },
            ),
    );
  }
}

IconData _icon(NoticeCategory category) {
  return switch (category) {
    NoticeCategory.exams => Icons.campaign_rounded,
    NoticeCategory.classes => Icons.videocam_outlined,
    NoticeCategory.general => Icons.notifications_none_rounded,
  };
}
