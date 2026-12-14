import 'package:ten_ms_notice_board/features/notice/domain/entities/notice.dart';

abstract class NoticeRepository {
  Future<List<Notice>> fetchNotices();

  Future<void> saveRead(List<String> ids, bool isRead);

  /// The next fetch or save fails once, then behaves again.
  void armNextFailure();
}
