import 'package:ten_ms_notice_board/features/notice/domain/entities/notice.dart';
import 'package:equatable/equatable.dart';

enum NoticePhase { loading, ready, empty, failure }

enum NoticeFilter { all, unread, exams, classes }

enum NoticeLanguage { en, bn }

enum NoticeBannerCode {
  saveReadFailed,
  saveUnreadFailed,
  markedRead,
  markedUnread,
}

class NoticeBanner extends Equatable {
  const NoticeBanner({
    required this.ticket,
    required this.code,
    required this.ids,
    required this.asRead,
    required this.isUndo,
  });

  final int ticket;
  final NoticeBannerCode code;
  final List<String> ids;
  final bool asRead;
  final bool isUndo;

  @override
  List<Object?> get props => [ticket, code, ids, asRead, isUndo];
}

class NoticeBoardState extends Equatable {
  const NoticeBoardState({
    this.phase = NoticePhase.loading,
    this.notices = const [],
    this.filter = NoticeFilter.all,
    this.language = NoticeLanguage.en,
    this.expandedId,
    this.busyIds = const [],
    this.failArmed = false,
    this.banner,
  });

  final NoticePhase phase;
  final List<Notice> notices;
  final NoticeFilter filter;
  final NoticeLanguage language;
  final String? expandedId;
  final List<String> busyIds;
  final bool failArmed;
  final NoticeBanner? banner;

  int get unreadCount => notices.where((notice) => !notice.isRead).length;

  List<Notice> get visible {
    return notices.where((notice) {
      return switch (filter) {
        NoticeFilter.all => true,
        NoticeFilter.unread => !notice.isRead,
        NoticeFilter.exams => notice.category == NoticeCategory.exams,
        NoticeFilter.classes => notice.category == NoticeCategory.classes,
      };
    }).toList();
  }

  NoticeBoardState copyWith({
    NoticePhase? phase,
    List<Notice>? notices,
    NoticeFilter? filter,
    NoticeLanguage? language,
    String? expandedId,
    bool clearExpanded = false,
    List<String>? busyIds,
    bool? failArmed,
    NoticeBanner? banner,
    bool clearBanner = false,
  }) {
    return NoticeBoardState(
      phase: phase ?? this.phase,
      notices: notices ?? this.notices,
      filter: filter ?? this.filter,
      language: language ?? this.language,
      expandedId: clearExpanded ? null : (expandedId ?? this.expandedId),
      busyIds: busyIds ?? this.busyIds,
      failArmed: failArmed ?? this.failArmed,
      banner: clearBanner ? null : (banner ?? this.banner),
    );
  }

  @override
  List<Object?> get props => [
    phase,
    notices,
    filter,
    language,
    expandedId,
    busyIds,
    failArmed,
    banner,
  ];
}
