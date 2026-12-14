import 'package:ten_ms_notice_board/config/bloc/app_bloc_observer.dart';
import 'package:ten_ms_notice_board/config/dependency/dependency_injection.dart';
import 'package:ten_ms_notice_board/my_app.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  Bloc.observer = AppBlocObserver();

  if (kDebugMode) {
    ErrorWidget.builder = (FlutterErrorDetails details) {
      debugPrint('Flutter error: ${details.exception}');
      return const Center(child: Text('Oops, something went wrong'));
    };
  }

  WidgetsFlutterBinding.ensureInitialized();

  await init();

  runApp(const MyApp());
}

Future<void> init() async {
  _diInit();
  // await Future.wait([dotenv.load()]);
}

void _diInit() {
  final dI = DependencyInjection();
  dI.dependencies();
}
