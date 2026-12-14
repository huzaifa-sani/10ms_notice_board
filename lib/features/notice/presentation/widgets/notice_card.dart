import 'package:core_kit/core_kit.dart';
import 'package:ten_ms_notice_board/config/theme/notice_palette.dart';
import 'package:material_ui/material_ui.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    required this.id,
    required this.title,
    required this.meta,
    required this.body,
    required this.icon,
    required this.isRead,
    required this.isExpanded,
    required this.badge,
    required this.readLabel,
    required this.unreadLabel,
    required this.onTap,
    required this.onSwipe,
    this.attachmentLabel,
    super.key,
  });

  final String id;
  final String title;
  final String meta;
  final String body;
  final IconData icon;
  final bool isRead;
  final bool isExpanded;
  final String? badge;
  final String? attachmentLabel;
  final String readLabel;
  final String unreadLabel;
  final VoidCallback onTap;
  final ValueChanged<bool> onSwipe;

  @override
  Widget build(BuildContext context) {
    final palette = context.noticePalette;

    return Dismissible(
      key: ValueKey('$id-$isRead'),
      direction: DismissDirection.horizontal,
      confirmDismiss: (direction) async {
        onSwipe(direction == DismissDirection.startToEnd);
        return false;
      },
      background: _SwipeHint(
        label: readLabel,
        align: Alignment.centerLeft,
        color: palette.wash,
        foreground: palette.brand,
      ),
      secondaryBackground: _SwipeHint(
        label: unreadLabel,
        align: Alignment.centerRight,
        color: palette.wash,
        foreground: palette.ink,
      ),
      child: Padding(
        padding: EdgeInsets.only(bottom: 12.h),
        child: Material(
          color: palette.card,
          borderRadius: BorderRadius.circular(16.r),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16.r),
            child: Container(
              padding: EdgeInsets.all(14.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: palette.line),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _LeadingIcon(icon: icon, muted: isRead),
                      12.width,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CkText(
                              text: title,
                              fontSize: 16,
                              fontWeight: isRead
                                  ? FontWeight.w500
                                  : FontWeight.w700,
                              textColor: isRead ? palette.muted : palette.ink,
                              textAlign: TextAlign.left,
                              maxLines: isExpanded ? 3 : 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            4.height,
                            CkText(
                              text: meta,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              textColor: palette.muted,
                              textAlign: TextAlign.left,
                            ),
                          ],
                        ),
                      ),
                      if (badge != null) ...[
                        8.width,
                        CkText(
                          text: badge!,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          textColor: palette.brand,
                        ),
                      ],
                    ],
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOut,
                    alignment: Alignment.topCenter,
                    child: isExpanded
                        ? _ExpandedBody(
                            body: body,
                            attachmentLabel: attachmentLabel,
                          )
                        : const SizedBox(width: double.infinity),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LeadingIcon extends StatelessWidget {
  const _LeadingIcon({required this.icon, required this.muted});

  final IconData icon;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final palette = context.noticePalette;
    return Container(
      width: 40.w,
      height: 40.w,
      decoration: BoxDecoration(
        color: muted ? palette.line : palette.wash,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Icon(
        icon,
        size: 20.w,
        color: muted ? palette.muted : palette.brand,
      ),
    );
  }
}

class _ExpandedBody extends StatelessWidget {
  const _ExpandedBody({required this.body, this.attachmentLabel});

  final String body;
  final String? attachmentLabel;

  @override
  Widget build(BuildContext context) {
    final palette = context.noticePalette;
    return Padding(
      padding: EdgeInsets.only(top: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(height: 1, color: palette.line),
          12.height,
          CkText(
            text: body,
            fontSize: 14,
            fontWeight: FontWeight.w400,
            textColor: palette.ink,
            textAlign: TextAlign.left,
          ),
          if (attachmentLabel != null) ...[
            12.height,
            _AttachmentChip(label: attachmentLabel!),
          ],
        ],
      ),
    );
  }
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = context.noticePalette;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: palette.card,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: palette.brand),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.attach_file, size: 16.w, color: palette.brand),
          4.width,
          CkText(
            text: label,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            textColor: palette.brand,
          ),
        ],
      ),
    );
  }
}

class _SwipeHint extends StatelessWidget {
  const _SwipeHint({
    required this.label,
    required this.align,
    required this.color,
    required this.foreground,
  });

  final String label;
  final Alignment align;
  final Color color;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: align,
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: CkText(
        text: label,
        fontSize: 13,
        fontWeight: FontWeight.w800,
        textColor: foreground,
      ),
    );
  }
}
