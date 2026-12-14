import 'package:ten_ms_notice_board/config/dependency/core_dependency.dart';
import 'package:ten_ms_notice_board/config/dependency/real_repository_dependency.dart';
import 'package:get_it/get_it.dart';

GetIt getIt = GetIt.instance;

class DependencyInjection {
  void dependencies() {
    CoreDependency.dependencies();

    //repositroy
    // MockRepositoryDependency.dependencies();
    RealRepositoryDependency.dependencies();
  }
}
