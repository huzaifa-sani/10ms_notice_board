import 'package:ten_ms_notice_board/features/notice/domain/entities/notice.dart';
import 'package:ten_ms_notice_board/features/notice/presentation/cubit/notice_state.dart';

/// English and Bangla copy for the notice board. Widgets never hard-code it.
class NoticeCopy {
  const NoticeCopy(this.language);

  final NoticeLanguage language;

  String get boardTitle => _t('Notices', 'নোটিশ');
  String get markAllRead => _t('Mark all read', 'সব পড়ুন');
  String get all => _t('All', 'সব');
  String get unread => _t('Unread', 'অপঠিত');
  String get exams => _t('Exams', 'পরীক্ষা');
  String get classes => _t('Classes', 'ক্লাস');
  String get fresh => _t('New', 'নতুন');
  String get emptyTitle => _t('No notices yet', 'এখনো কোনো নোটিশ নেই');
  String get emptyMessage => _t(
    'New notices from your school show up here',
    'স্কুলের নতুন নোটিশ এখানে দেখা যাবে',
  );
  String get caughtUpTitle => _t("You're all caught up", 'সব পড়ে ফেলেছেন');
  String get caughtUpMessage =>
      _t('Unread notices will show up here', 'অপঠিত নোটিশ এখানে দেখা যাবে');
  String get errorTitle => _t("Couldn't load notices", 'নোটিশ লোড করা যায়নি');
  String get errorMessage => _t(
    'Check your connection and try again.',
    'কানেকশন দেখে আবার চেষ্টা করুন।',
  );
  String get retry => _t('Retry', 'আবার চেষ্টা');
  String get retryAction => _t('RETRY', 'আবার');
  String get undoAction => _t('UNDO', 'ফিরিয়ে নিন');
  String get attachment => _t('Attachment', 'সংযুক্তি');
  String get markRead => _t('Read', 'পড়া');
  String get markUnread => _t('Unread', 'অপঠিত');
  String get languageLabel => _t('বাং', 'EN');
  String get failNext => _t('Fail next', 'পরেরটা ফেল');
  String get themeLabel => _t('Theme', 'থিম');
  String get lightMode => _t('Light', 'লাইট');
  String get darkMode => _t('Dark', 'ডার্ক');

  String titleOf(Notice notice) =>
      language == NoticeLanguage.en ? notice.titleEn : notice.titleBn;

  String bodyOf(Notice notice) =>
      language == NoticeLanguage.en ? notice.bodyEn : notice.bodyBn;

  String categoryOf(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.exams => exams,
      NoticeCategory.classes => classes,
      NoticeCategory.general => _t('General', 'সাধারণ'),
    };
  }

  String bannerMessage(NoticeBannerCode code) {
    return switch (code) {
      NoticeBannerCode.saveReadFailed => _t(
        "Couldn't mark as read",
        'পড়া হিসেবে রাখা যায়নি',
      ),
      NoticeBannerCode.saveUnreadFailed => _t(
        "Couldn't mark as unread",
        'অপঠিত করা যায়নি',
      ),
      NoticeBannerCode.markedRead => _t('Marked as read', 'পড়া হয়েছে'),
      NoticeBannerCode.markedUnread => _t('Marked as unread', 'অপঠিত হয়েছে'),
    };
  }

  String ago(DateTime time) {
    final delta = DateTime.now().difference(time);
    if (delta.inMinutes < 1) return _t('Just now', 'এইমাত্র');
    if (delta.inHours < 1) {
      final count = delta.inMinutes;
      return _t('$count m ago', '$count মি. আগে');
    }
    if (delta.inHours < 24) {
      final count = delta.inHours;
      return _t('$count h ago', '$count ঘ. আগে');
    }
    if (delta.inHours < 48) return _t('Yesterday', 'গতকাল');
    const enDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const bnDays = ['সোম', 'মঙ্গল', 'বুধ', 'বৃহ', 'শুক্র', 'শনি', 'রবি'];
    final index = time.weekday - 1;
    return _t(enDays[index], bnDays[index]);
  }

  String _t(String en, String bn) => language == NoticeLanguage.en ? en : bn;
}
