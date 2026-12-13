import 'dart:convert';

import 'package:core_kit/core_kit.dart';

/// Read flags kept in [CkStorage] so they survive an app restart.
class NoticeReadStore {
  static const _key = 'notice.read.flags';

  Future<Map<String, bool>> read() async {
    final raw = await CkStorage.read(_key);
    if (raw == null || raw.isEmpty) return {};

    final decoded = jsonDecode(raw);
    if (decoded is! Map) return {};

    return {
      for (final entry in decoded.entries)
        if (entry.value is bool) entry.key.toString(): entry.value as bool,
    };
  }

  Future<void> write(List<String> ids, bool isRead) async {
    final current = await read();
    for (final id in ids) {
      current[id] = isRead;
    }
    await CkStorage.write(_key, jsonEncode(current));
  }
}
