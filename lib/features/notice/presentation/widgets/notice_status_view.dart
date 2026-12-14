import 'package:core_kit/core_kit.dart';
import 'package:ten_ms_notice_board/config/theme/notice_palette.dart';
import 'package:material_ui/material_ui.dart';

class NoticeStatusView extends StatelessWidget {
  const NoticeStatusView({
    required this.icon,
    required this.iconColor,
    required this.discColor,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final IconData icon;
  final Color iconColor;
  final Color discColor;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final palette = context.noticePalette;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 48.h),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 88.w,
            height: 88.w,
            decoration: BoxDecoration(color: discColor, shape: BoxShape.circle),
            child: Icon(icon, size: 36.w, color: iconColor),
          ),
          20.height,
          CkText(
            text: title,
            fontSize: 18,
            fontWeight: FontWeight.w800,
            textColor: palette.ink,
          ),
          8.height,
          CkText(
            text: message,
            fontSize: 14,
            fontWeight: FontWeight.w400,
            textColor: palette.muted,
          ),
          if (actionLabel != null && onAction != null) ...[
            20.height,
            CkButton(
              titleText: actionLabel!,
              onTap: onAction,
              buttonColor: palette.brand,
              titleColor: palette.onBrand,
              titleSize: 15,
              titleWeight: FontWeight.w700,
              buttonHeight: 44,
              buttonWidth: 140,
              buttonRadius: 22,
            ),
          ],
        ],
      ),
    );
  }
}
