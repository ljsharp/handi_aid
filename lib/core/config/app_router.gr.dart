// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i12;
import 'package:flutter/material.dart' as _i13;
import 'package:handi_ai/feature/auth/presentation/login_page.dart' as _i7;
import 'package:handi_ai/feature/dashboard/presentation/dashboard_screen.dart'
    as _i1;
import 'package:handi_ai/feature/deafblind/presentation/deafblind_page.dart'
    as _i2;
import 'package:handi_ai/feature/learn_gsl/domain/entities/lesson_entity.dart'
    as _i14;
import 'package:handi_ai/feature/learn_gsl/presentation/lesson_detail_page.dart'
    as _i4;
import 'package:handi_ai/feature/learn_gsl/presentation/lesson_list_page.dart'
    as _i5;
import 'package:handi_ai/feature/level/presentation/level_selector_page.dart'
    as _i6;
import 'package:handi_ai/feature/onboarding/presentation/welcome_page.dart'
    as _i10;
import 'package:handi_ai/feature/sign_to_text/presentation/sign_to_text_page.dart'
    as _i8;
import 'package:handi_ai/feature/speech_to_sign/presentation/speech_to_sign_page.dart'
    as _i9;
import 'package:handi_ai/feature/welcome/presentation/screens/init.screen.dart'
    as _i3;
import 'package:handi_ai/feature/welcome/presentation/screens/welcome_screen.dart'
    as _i11;

/// generated route for
/// [_i1.DashboardScreen]
class DashboardRoute extends _i12.PageRouteInfo<void> {
  const DashboardRoute({List<_i12.PageRouteInfo>? children})
      : super(
          DashboardRoute.name,
          initialChildren: children,
        );

  static const String name = 'DashboardRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i1.DashboardScreen();
    },
  );
}

/// generated route for
/// [_i2.DeafblindPage]
class DeafblindPage extends _i12.PageRouteInfo<void> {
  const DeafblindPage({List<_i12.PageRouteInfo>? children})
      : super(
          DeafblindPage.name,
          initialChildren: children,
        );

  static const String name = 'DeafblindPage';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i2.DeafblindPage();
    },
  );
}

/// generated route for
/// [_i3.InitScreen]
class InitRoute extends _i12.PageRouteInfo<void> {
  const InitRoute({List<_i12.PageRouteInfo>? children})
      : super(
          InitRoute.name,
          initialChildren: children,
        );

  static const String name = 'InitRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i3.InitScreen();
    },
  );
}

/// generated route for
/// [_i4.LessonDetailPage]
class LessonDetailPage extends _i12.PageRouteInfo<LessonDetailPageArgs> {
  LessonDetailPage({
    _i13.Key? key,
    required _i14.LessonEntity lesson,
    List<_i12.PageRouteInfo>? children,
  }) : super(
          LessonDetailPage.name,
          args: LessonDetailPageArgs(
            key: key,
            lesson: lesson,
          ),
          initialChildren: children,
        );

  static const String name = 'LessonDetailPage';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<LessonDetailPageArgs>();
      return _i4.LessonDetailPage(
        key: args.key,
        lesson: args.lesson,
      );
    },
  );
}

class LessonDetailPageArgs {
  const LessonDetailPageArgs({
    this.key,
    required this.lesson,
  });

  final _i13.Key? key;

  final _i14.LessonEntity lesson;

  @override
  String toString() {
    return 'LessonDetailPageArgs{key: $key, lesson: $lesson}';
  }
}

/// generated route for
/// [_i5.LessonListPage]
class LessonListPage extends _i12.PageRouteInfo<void> {
  const LessonListPage({List<_i12.PageRouteInfo>? children})
      : super(
          LessonListPage.name,
          initialChildren: children,
        );

  static const String name = 'LessonListPage';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i5.LessonListPage();
    },
  );
}

/// generated route for
/// [_i6.LevelSelectorPage]
class LevelSelectorPage extends _i12.PageRouteInfo<LevelSelectorPageArgs> {
  LevelSelectorPage({
    _i13.Key? key,
    required String name,
    List<_i12.PageRouteInfo>? children,
  }) : super(
          LevelSelectorPage.name,
          args: LevelSelectorPageArgs(
            key: key,
            name: name,
          ),
          initialChildren: children,
        );

  static const String name = 'LevelSelectorPage';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<LevelSelectorPageArgs>();
      return _i6.LevelSelectorPage(
        key: args.key,
        name: args.name,
      );
    },
  );
}

class LevelSelectorPageArgs {
  const LevelSelectorPageArgs({
    this.key,
    required this.name,
  });

  final _i13.Key? key;

  final String name;

  @override
  String toString() {
    return 'LevelSelectorPageArgs{key: $key, name: $name}';
  }
}

/// generated route for
/// [_i7.LoginPage]
class LoginPage extends _i12.PageRouteInfo<void> {
  const LoginPage({List<_i12.PageRouteInfo>? children})
      : super(
          LoginPage.name,
          initialChildren: children,
        );

  static const String name = 'LoginPage';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i7.LoginPage();
    },
  );
}

/// generated route for
/// [_i8.SignToTextPage]
class SignToTextPage extends _i12.PageRouteInfo<void> {
  const SignToTextPage({List<_i12.PageRouteInfo>? children})
      : super(
          SignToTextPage.name,
          initialChildren: children,
        );

  static const String name = 'SignToTextPage';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i8.SignToTextPage();
    },
  );
}

/// generated route for
/// [_i9.SpeechToSignPage]
class SpeechToSignPage extends _i12.PageRouteInfo<void> {
  const SpeechToSignPage({List<_i12.PageRouteInfo>? children})
      : super(
          SpeechToSignPage.name,
          initialChildren: children,
        );

  static const String name = 'SpeechToSignPage';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i9.SpeechToSignPage();
    },
  );
}

/// generated route for
/// [_i10.WelcomePage]
class WelcomePage extends _i12.PageRouteInfo<void> {
  const WelcomePage({List<_i12.PageRouteInfo>? children})
      : super(
          WelcomePage.name,
          initialChildren: children,
        );

  static const String name = 'WelcomePage';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i10.WelcomePage();
    },
  );
}

/// generated route for
/// [_i11.WelcomeScreen]
class WelcomeRoute extends _i12.PageRouteInfo<void> {
  const WelcomeRoute({List<_i12.PageRouteInfo>? children})
      : super(
          WelcomeRoute.name,
          initialChildren: children,
        );

  static const String name = 'WelcomeRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i11.WelcomeScreen();
    },
  );
}
