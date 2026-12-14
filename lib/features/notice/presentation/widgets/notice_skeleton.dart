import 'package:core_kit/core_kit.dart';
import 'package:ten_ms_notice_board/config/theme/notice_palette.dart';
import 'package:material_ui/material_ui.dart';

class NoticeSkeleton extends StatelessWidget {
  const NoticeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          for (var index = 0; index < 4; index++) ...[
            const _SkeletonTile(),
            12.height,
          ],
        ],
      ),
    );
  }
}

class _SkeletonTile extends StatelessWidget {
  const _SkeletonTile();

  @override
  Widget build(BuildContext context) {
    final palette = context.noticePalette;
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: palette.card,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: palette.line),
      ),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: palette.line,
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          12.width,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _bar(palette, width: 160.w, height: 12.h),
                8.height,
                _bar(palette, width: 110.w, height: 10.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bar(
    NoticePalette palette, {
    required double width,
    required double height,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: palette.line,
        borderRadius: BorderRadius.circular(8.r),
      ),
    );
  }
}
