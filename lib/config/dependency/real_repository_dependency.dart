
import 'package:cubit_template/features/info/repository/info_repository.dart';
import 'package:get_it/get_it.dart';

class RealRepositoryDependency {
  static void dependencies() {
    GetIt.I.registerLazySingleton<InfoRepository>(() => InfoRepository());
  }
}
