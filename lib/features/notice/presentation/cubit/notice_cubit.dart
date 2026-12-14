import 'package:ten_ms_notice_board/config/bloc/safe_cubit.dart';
import 'package:ten_ms_notice_board/features/notice/domain/entities/notice.dart';
import 'package:ten_ms_notice_board/features/notice/domain/entities/notice_failure.dart';
import 'package:ten_ms_notice_board/features/notice/domain/repositories/notice_repository.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/cubit/notice_state.dart';

class NoticeCubit extends SafeCubit<NoticeBoardState> {
  NoticeCubit(this._repository) : super(const NoticeBoardState());

  final NoticeRepository _repository;
  int _ticket = 0;

  Future<void> load({bool refresh = false}) async {
    if (state.busyIds.isNotEmpty) return;

    if (!refresh) {
      emit(
        state.copyWith(
          phase: NoticePhase.loading,
          clearBanner: true,
          clearExpanded: true,
        ),
      );
    }

    try {
      final notices = await _repository.fetchNotices();
      if (isClosed) return;
      final expandedStillThere = notices.any(
        (notice) => notice.id == state.expandedId,
      );
      emit(
        state.copyWith(
          phase: notices.isEmpty ? NoticePhase.empty : NoticePhase.ready,
          notices: notices,
          failArmed: false,
          clearExpanded: !expandedStillThere,
        ),
      );
    } on NoticeSyncException {
      if (isClosed) return;
      emit(state.copyWith(phase: NoticePhase.failure, failArmed: false));
    }
  }

  Future<void> refresh() => load(refresh: true);

  void setFilter(NoticeFilter filter) {
    emit(state.copyWith(filter: filter));
  }

  void toggleLanguage() {
    emit(
      state.copyWith(
        language: state.language == NoticeLanguage.en
            ? NoticeLanguage.bn
            : NoticeLanguage.en,
      ),
    );
  }

  void armNextFailure() {
    _repository.armNextFailure();
    emit(state.copyWith(failArmed: true));
  }

  void open(String id) {
    final notice = _find(id);
    if (notice == null || state.busyIds.contains(id)) return;

    if (notice.isRead) {
      final collapse = state.expandedId == id;
      emit(
        state.copyWith(
          expandedId: collapse ? null : id,
          clearExpanded: collapse,
        ),
      );
      return;
    }

    emit(state.copyWith(expandedId: id));
    _mark(ids: [id], asRead: true, offerUndo: false, collapseOnFailure: true);
  }

  void swipe(String id, bool asRead) {
    _mark(ids: [id], asRead: asRead, offerUndo: true);
  }

  Future<void> markAllRead() {
    final ids = [
      for (final notice in state.notices)
        if (!notice.isRead) notice.id,
    ];
    return _mark(
      ids: ids,
      asRead: true,
      offerUndo: false,
      collapseOnFailure: true,
    );
  }

  Future<void> onBannerAction() {
    final banner = state.banner;
    if (banner == null) return Future<void>.value();
    return _mark(
      ids: banner.ids,
      asRead: banner.asRead,
      offerUndo: false,
      collapseOnFailure: !banner.isUndo,
    );
  }

  Future<void> _mark({
    required List<String> ids,
    required bool asRead,
    required bool offerUndo,
    bool collapseOnFailure = false,
  }) async {
    final pending = [
      for (final id in ids)
        if (_find(id)?.isRead != asRead) id,
    ];
    if (pending.isEmpty || pending.any(state.busyIds.contains)) return;

    final before = state.notices;
    final expandedBefore = state.expandedId;
    final ticket = ++_ticket;

    emit(
      state.copyWith(
        notices: _withRead(state.notices, pending, asRead),
        busyIds: [...state.busyIds, ...pending],
        clearBanner: true,
      ),
    );

    try {
      await _repository.saveRead(pending, asRead);
      if (isClosed) return;
      emit(
        state.copyWith(
          busyIds: _without(state.busyIds, pending),
          failArmed: false,
          banner: offerUndo
              ? NoticeBanner(
                  ticket: ticket,
                  code: asRead
                      ? NoticeBannerCode.markedRead
                      : NoticeBannerCode.markedUnread,
                  ids: pending,
                  asRead: !asRead,
                  isUndo: true,
                )
              : null,
          clearBanner: !offerUndo,
        ),
      );
    } on NoticeSyncException {
      if (isClosed) return;
      emit(
        state.copyWith(
          notices: before,
          busyIds: _without(state.busyIds, pending),
          failArmed: false,
          clearExpanded: collapseOnFailure && pending.contains(expandedBefore),
          banner: NoticeBanner(
            ticket: ticket,
            code: asRead
                ? NoticeBannerCode.saveReadFailed
                : NoticeBannerCode.saveUnreadFailed,
            ids: pending,
            asRead: asRead,
            isUndo: false,
          ),
        ),
      );
    }
  }

  Notice? _find(String id) {
    for (final notice in state.notices) {
      if (notice.id == id) return notice;
    }
    return null;
  }

  List<Notice> _withRead(List<Notice> source, List<String> ids, bool isRead) {
    return [
      for (final notice in source)
        if (ids.contains(notice.id))
          notice.copyWith(isRead: isRead)
        else
          notice,
    ];
  }

  List<String> _without(List<String> source, List<String> ids) {
    return [
      for (final id in source)
        if (!ids.contains(id)) id,
    ];
  }
}
