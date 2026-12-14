import 'dart:convert';

import 'package:ten_ms_notice_board/features/notice/data/datasources/notice_read_store.dart';
import 'package:ten_ms_notice_board/features/notice/data/models/notice_model.dart';
import 'package:ten_ms_notice_board/features/notice/domain/entities/notice_failure.dart';
import 'package:flutter/services.dart';

/// List load stays on screen long enough to see the skeleton.
const noticeLoadDelay = Duration(seconds: 5);

/// A failed mark should roll back without a long freeze.
const noticeSaveDelay = Duration(milliseconds: 700);

class NoticeMockSource {
  NoticeMockSource(this._store);

  final NoticeReadStore _store;
  final List<NoticeModel> _memory = [];
  bool _loaded = false;
  bool _failNext = false;

  void armNextFailure() => _failNext = true;

  Future<List<NoticeModel>> fetch() async {
    await Future<void>.delayed(noticeLoadDelay);
    _throwIfArmed();
    await _ensureMemory();
    return List<NoticeModel>.unmodifiable(_memory);
  }

  Future<void> saveRead(List<String> ids, bool isRead) async {
    await Future<void>.delayed(noticeSaveDelay);
    _throwIfArmed();
    await _ensureMemory();
    for (var index = 0; index < _memory.length; index++) {
      final notice = _memory[index];
      if (ids.contains(notice.id)) {
        _memory[index] = notice.copyWith(isRead: isRead);
      }
    }
    await _store.write(ids, isRead);
  }

  Future<void> _ensureMemory() async {
    if (_loaded) return;

    final raw = await rootBundle.loadString('assets/mock/notices.json');
    final body = jsonDecode(raw) as Map<String, dynamic>;
    final serverTime =
        DateTime.tryParse('${body['server_time']}') ?? DateTime.now();
    // Empty board: comment out the next line and uncomment the one after it.
    final List<dynamic> rows = body['notices'] as List<dynamic>;
    // final List<dynamic> rows = const <dynamic>[];
    final stored = await _store.read();

    _memory
      ..clear()
      ..addAll([
        for (final row in rows)
          NoticeModel.fromJson(
            row as Map<String, dynamic>,
            serverTime: serverTime,
            isRead: stored['${row['id']}'] ?? row['is_read'] as bool,
          ),
      ]);
    _loaded = true;
  }

  void _throwIfArmed() {
    if (!_failNext) return;
    _failNext = false;
    throw const NoticeSyncException();
  }
}
