// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i5;
import 'package:ten_ms_notice_board/features/home/home_screen.dart' as _i1;
import 'package:ten_ms_notice_board/features/info/cubit/info_state.dart' as _i7;
import 'package:ten_ms_notice_board/features/info/screens/info_screen.dart' as _i2;
import 'package:ten_ms_notice_board/features/notice/presentation/screens/notice_screen.dart'
    as _i3;
import 'package:ten_ms_notice_board/features/splash/screens/splash_screen.dart'
    as _i4;
import 'package:material_ui/material_ui.dart' as _i6;

/// generated route for
/// [_i1.HomeScreen]
class HomeRoute extends _i5.PageRouteInfo<void> {
  const HomeRoute({List<_i5.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i1.HomeScreen();
    },
  );
}

/// generated route for
/// [_i2.InfoScreen]
class InfoRoute extends _i5.PageRouteInfo<InfoRouteArgs> {
  InfoRoute({
    _i6.Key? key,
    required _i7.InfoType type,
    List<_i5.PageRouteInfo>? children,
  }) : super(
         InfoRoute.name,
         args: InfoRouteArgs(key: key, type: type),
         initialChildren: children,
       );

  static const String name = 'InfoRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<InfoRouteArgs>();
      return _i2.InfoScreen(key: args.key, type: args.type);
    },
  );
}

class InfoRouteArgs {
  const InfoRouteArgs({this.key, required this.type});

  final _i6.Key? key;

  final _i7.InfoType type;

  @override
  String toString() {
    return 'InfoRouteArgs{key: $key, type: $type}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InfoRouteArgs) return false;
    return key == other.key && type == other.type;
  }

  @override
  int get hashCode => key.hashCode ^ type.hashCode;
}

/// generated route for
/// [_i3.NoticeScreen]
class NoticeRoute extends _i5.PageRouteInfo<void> {
  const NoticeRoute({List<_i5.PageRouteInfo>? children})
    : super(NoticeRoute.name, initialChildren: children);

  static const String name = 'NoticeRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i3.NoticeScreen();
    },
  );
}

/// generated route for
/// [_i4.SplashScreen]
class SplashRoute extends _i5.PageRouteInfo<void> {
  const SplashRoute({List<_i5.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i4.SplashScreen();
    },
  );
}
