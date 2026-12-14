import 'package:ten_ms_notice_board/features/notice/domain/entities/notice.dart';

class NoticeModel {
  const NoticeModel({
    required this.id,
    required this.category,
    required this.titleEn,
    required this.titleBn,
    required this.bodyEn,
    required this.bodyBn,
    required this.publishedAt,
    required this.isRead,
    this.link,
  });

  final String id;
  final NoticeCategory category;
  final String titleEn;
  final String titleBn;
  final String bodyEn;
  final String bodyBn;
  final DateTime publishedAt;
  final bool isRead;
  final String? link;

  factory NoticeModel.fromJson(
    Map<String, dynamic> json, {
    DateTime? serverTime,
    bool? isRead,
  }) {
    return NoticeModel(
      id: json['id'] as String,
      category: _category(json['category'] as String),
      titleEn: json['title_en'] as String,
      titleBn: json['title_bn'] as String,
      bodyEn: json['body_en'] as String,
      bodyBn: json['body_bn'] as String,
      publishedAt: _publishedAt(
        json['published_at'] as String,
        serverTime ?? DateTime.now(),
      ),
      isRead: isRead ?? json['is_read'] as bool,
      link: json['link'] as String?,
    );
  }

  NoticeModel copyWith({bool? isRead}) {
    return NoticeModel(
      id: id,
      category: category,
      titleEn: titleEn,
      titleBn: titleBn,
      bodyEn: bodyEn,
      bodyBn: bodyBn,
      publishedAt: publishedAt,
      isRead: isRead ?? this.isRead,
      link: link,
    );
  }

  Notice toEntity() {
    return Notice(
      id: id,
      category: category,
      titleEn: titleEn,
      titleBn: titleBn,
      bodyEn: bodyEn,
      bodyBn: bodyBn,
      publishedAt: publishedAt,
      isRead: isRead,
      link: link,
    );
  }

  static DateTime _publishedAt(String raw, DateTime serverTime) {
    final parsed = DateTime.tryParse(raw);
    if (parsed != null) return parsed;

    final parts = raw.split(':');
    if (parts.length < 2) {
      throw FormatException('Bad published_at: $raw');
    }
    return DateTime(
      serverTime.year,
      serverTime.month,
      serverTime.day,
      int.parse(parts[0]),
      int.parse(parts[1]),
      parts.length > 2 ? int.parse(parts[2]) : 0,
    );
  }

  static NoticeCategory _category(String raw) {
    return switch (raw) {
      'classes' => NoticeCategory.classes,
      'exams' => NoticeCategory.exams,
      'general' => NoticeCategory.general,
      _ => throw FormatException('Unknown notice category: $raw'),
    };
  }
}
