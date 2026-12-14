import 'package:ten_ms_notice_board/features/notice/data/datasources/notice_mock_source.dart';
import 'package:ten_ms_notice_board/features/notice/domain/entities/notice.dart';
import 'package:ten_ms_notice_board/features/notice/domain/entities/notice_failure.dart';
import 'package:ten_ms_notice_board/features/notice/domain/repositories/notice_repository.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl(this._source);

  final NoticeMockSource _source;

  @override
  Future<List<Notice>> fetchNotices() async {
    try {
      final models = await _source.fetch();
      final notices = [for (final model in models) model.toEntity()]
        ..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
      return notices;
    } on NoticeSyncException {
      rethrow;
    } catch (_) {
      throw const NoticeSyncException();
    }
  }

  @override
  Future<void> saveRead(List<String> ids, bool isRead) async {
    try {
      await _source.saveRead(ids, isRead);
    } on NoticeSyncException {
      rethrow;
    } catch (_) {
      throw const NoticeSyncException();
    }
  }

  @override
  void armNextFailure() => _source.armNextFailure();
}
