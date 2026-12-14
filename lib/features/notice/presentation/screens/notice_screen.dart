import 'package:auto_route/auto_route.dart';
import 'package:ten_ms_notice_board/config/bloc/cubit_scope.dart';
import 'package:ten_ms_notice_board/config/theme/cubit/theme_cubit.dart';
import 'package:ten_ms_notice_board/config/theme/notice_palette.dart';
import 'package:ten_ms_notice_board/features/notice/domain/repositories/notice_repository.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/cubit/notice_cubit.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/cubit/notice_state.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/widgets/notice_banner.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/widgets/notice_copy.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/widgets/notice_header.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/widgets/notice_list.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/widgets/notice_skeleton.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/widgets/notice_status_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class NoticeScreen extends StatelessWidget {
  const NoticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CubitScope<NoticeCubit, NoticeBoardState>(
      create: () => NoticeCubit(GetIt.I<NoticeRepository>())..load(),
      builder: (context, cubit, state) {
        final copy = NoticeCopy(state.language);
        final palette = context.noticePalette;
        final isDark = context.read<ThemeCubit>().state == ThemeMode.dark;
        final banner = state.banner;

        return Scaffold(
          backgroundColor: palette.page,
          body: SafeArea(
            child: Stack(
              children: [
                Column(
                  children: [
                    NoticeHeader(
                      copy: copy,
                      unreadCount: state.unreadCount,
                      filter: state.filter,
                      showFilters: state.phase == NoticePhase.ready,
                      showMarkAll: state.phase == NoticePhase.ready,
                      markAllEnabled:
                          state.unreadCount > 0 && state.busyIds.isEmpty,
                      failArmed: state.failArmed,
                      showTools: state.phase == NoticePhase.ready,
                      isDark: isDark,
                      onFilter: cubit.setFilter,
                      onLanguage: cubit.toggleLanguage,
                      onTheme: () => context.read<ThemeCubit>().toggleTheme(),
                      onArm: cubit.armNextFailure,
                      onMarkAll: cubit.markAllRead,
                    ),
                    Expanded(child: _body(state, cubit, copy, palette)),
                  ],
                ),
                if (banner != null)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: NoticeBannerBar(
                      message: copy.bannerMessage(banner.code),
                      actionLabel: banner.isUndo
                          ? copy.undoAction
                          : copy.retryAction,
                      onAction: cubit.onBannerAction,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _body(
    NoticeBoardState state,
    NoticeCubit cubit,
    NoticeCopy copy,
    NoticePalette palette,
  ) {
    return switch (state.phase) {
      NoticePhase.loading => const SingleChildScrollView(
        child: NoticeSkeleton(),
      ),
      NoticePhase.failure => Center(
        child: NoticeStatusView(
          icon: Icons.error_outline,
          iconColor: palette.danger,
          discColor: palette.danger.withValues(alpha: 0.12),
          title: copy.errorTitle,
          message: copy.errorMessage,
          actionLabel: copy.retry,
          onAction: cubit.load,
        ),
      ),
      NoticePhase.empty || NoticePhase.ready => NoticeList(
        notices: state.phase == NoticePhase.empty ? const [] : state.visible,
        language: state.language,
        expandedId: state.expandedId,
        onOpen: cubit.open,
        onSwipe: cubit.swipe,
        onRefresh: cubit.refresh,
        emptyIcon: state.phase == NoticePhase.empty
            ? Icons.campaign_outlined
            : Icons.mark_email_read_outlined,
        emptyTitle: state.phase == NoticePhase.empty
            ? copy.emptyTitle
            : copy.caughtUpTitle,
        emptyMessage: state.phase == NoticePhase.empty
            ? copy.emptyMessage
            : copy.caughtUpMessage,
        bottomPadding: state.banner == null ? 0 : 72,
      ),
    };
  }
}
