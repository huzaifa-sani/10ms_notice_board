import 'package:cubit_template/features/info/repository/info_repository.dart';
import 'package:cubit_template/features/notice/data/datasources/notice_mock_source.dart';
import 'package:cubit_template/features/notice/data/datasources/notice_read_store.dart';
import 'package:cubit_template/features/notice/data/repositories/notice_repository_impl.dart';
import 'package:cubit_template/features/notice/domain/repositories/notice_repository.dart';
import 'package:get_it/get_it.dart';

class RealRepositoryDependency {
  static void dependencies() {
    GetIt.I.registerLazySingleton<InfoRepository>(() => InfoRepository());
    GetIt.I.registerLazySingleton<NoticeRepository>(
      () => NoticeRepositoryImpl(NoticeMockSource(NoticeReadStore())),
    );
  }
}
