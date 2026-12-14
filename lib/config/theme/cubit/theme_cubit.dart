import 'package:ten_ms_notice_board/config/bloc/safe_cubit.dart';
import 'package:material_ui/material_ui.dart';

class ThemeCubit extends SafeCubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.light);

  void toggleTheme() {
    if (state == ThemeMode.dark) {
      emit(ThemeMode.light);
    } else {
      emit(ThemeMode.dark);
    }
  }
}
