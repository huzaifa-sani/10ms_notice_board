import 'package:core_kit/core_kit.dart';
import 'package:ten_ms_notice_board/config/theme/notice_palette.dart';
import 'package:material_ui/material_ui.dart';

class NoticeBannerBar extends StatelessWidget {
  const NoticeBannerBar({
    required this.message,
    required this.actionLabel,
    required this.onAction,
    super.key,
  });

  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final palette = context.noticePalette;

    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
      child: Material(
        color: palette.banner,
        borderRadius: BorderRadius.circular(14.r),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Row(
            children: [
              Expanded(
                child: CkText(
                  text: message,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  textColor: palette.onBanner,
                  textAlign: TextAlign.left,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              8.width,
              TextButton(
                onPressed: onAction,
                style: TextButton.styleFrom(
                  foregroundColor: palette.accent,
                  backgroundColor: Colors.transparent,
                  visualDensity: VisualDensity.compact,
                ),
                child: CkText(
                  text: actionLabel,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  textColor: palette.accent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
