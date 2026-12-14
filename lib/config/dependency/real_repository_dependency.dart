import 'package:ten_ms_notice_board/features/info/repository/info_repository.dart';
import 'package:ten_ms_notice_board/features/notice/data/datasources/notice_mock_source.dart';
import 'package:ten_ms_notice_board/features/notice/data/datasources/notice_read_store.dart';
import 'package:ten_ms_notice_board/features/notice/data/repositories/notice_repository_impl.dart';
import 'package:ten_ms_notice_board/features/notice/domain/repositories/notice_repository.dart';
import 'package:get_it/get_it.dart';

class RealRepositoryDependency {
  static void dependencies() {
    GetIt.I.registerLazySingleton<InfoRepository>(() => InfoRepository());
    GetIt.I.registerLazySingleton<NoticeRepository>(
      () => NoticeRepositoryImpl(NoticeMockSource(NoticeReadStore())),
    );
  }
}
