import 'dart:ui';

import 'package:core_kit/core_kit.dart';
import 'package:ten_ms_notice_board/config/api/api_end_point.dart';
import 'package:ten_ms_notice_board/config/core_kit/corekit_config/appbar_config.dart';
import 'package:ten_ms_notice_board/config/core_kit/corekit_config/input_config.dart';
import 'package:ten_ms_notice_board/config/core_kit/corekit_config/list_loader_config.dart';
import 'package:ten_ms_notice_board/config/core_kit/corekit_config/password_obscure_icon_config.dart';
import 'package:ten_ms_notice_board/config/core_kit/corekit_config/permission_config.dart';
import 'package:ten_ms_notice_board/config/core_kit/corekit_config/snackbar_config.dart';
import 'package:ten_ms_notice_board/config/core_kit/corekit_config/transport_config.dart';

class AppCoreKitConfig extends CoreKitConfig
    with
        AppbarConfig,
        InputConfig,
        SnackBarConfig,
        ListLoaderConfig,
        PermissionConfig,
        PasswordObscureIconConfig,
        TransportConfig {
  @override
  Size get designSize => const Size(428, 926);

  @override
  String get imageBaseUrl => ApiEndPoint.domain;

  @override
  int get splashDelayMs => 0;
  @override
  Future<void> Function()? get onInit => () async {
    //if app installed first time then delete.
    //save it in flutter shared preferese.
  };
}
