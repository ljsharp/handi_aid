// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:hive/hive.dart' as _i979;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../feature/auth/application/auth_notifier.dart' as _i883;
import '../../feature/auth/data/datasources/auth_local_data_source.dart'
    as _i811;
import '../../feature/auth/data/models/user_model.dart' as _i1021;
import '../../feature/auth/data/repositories/auth_repository_impl.dart'
    as _i263;
import '../../feature/auth/domain/repositories/auth_repository.dart' as _i488;
import '../../feature/auth/domain/usecases/get_logged_in_user.dart' as _i460;
import '../../feature/auth/domain/usecases/login_user.dart' as _i838;
import '../../feature/auth/domain/usecases/logout_user.dart' as _i1018;
import '../../feature/dashboard/data/datasources/dashboard_remote_data_source.dart'
    as _i128;
import '../../feature/learn_gsl/application/lesson_notifier.dart' as _i562;
import '../../feature/learn_gsl/data/datasources/lesson_local_data_source.dart'
    as _i800;
import '../../feature/learn_gsl/data/repositories/lesson_repository_impl.dart'
    as _i1023;
import '../../feature/learn_gsl/domain/repositories/lesson_repository.dart'
    as _i155;
import '../../feature/learn_gsl/domain/usecases/get_lessons.dart' as _i1042;
import '../../feature/learn_gsl/domain/usecases/save_lessons.dart' as _i731;
import '../../feature/level/application/level_notifier.dart' as _i123;
import '../../feature/level/data/datasources/level_local_data_source.dart'
    as _i435;
import '../../feature/level/data/repositories/level_repository_impl.dart'
    as _i918;
import '../../feature/level/domain/repositories/level_repository.dart' as _i951;
import '../../feature/level/domain/usecases/get_levels.dart' as _i461;
import '../../feature/level/domain/usecases/save_selected_level.dart' as _i722;
import '../../feature/onboarding/application/onboarding_notifier.dart' as _i242;
import '../../feature/onboarding/data/datasources/onboarding_local_data_source.dart'
    as _i172;
import '../../feature/onboarding/data/repositories/onboarding_repository_impl.dart'
    as _i1035;
import '../../feature/onboarding/domain/repositories/onboarding_repository.dart'
    as _i808;
import '../../feature/onboarding/domain/usecases/get_onboarding_completed.dart'
    as _i292;
import '../../feature/onboarding/domain/usecases/set_onboarding_completed.dart'
    as _i771;
import '../network/network_info.dart' as _i932;
import '../services/secure_storage_service.dart' as _i535;
import 'app_router.dart' as _i313;
import 'injectable_module.dart' as _i109;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final appModule = _$AppModule();
    final dioModule = _$DioModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    await gh.factoryAsync<_i361.Dio>(
      () => dioModule.dio,
      preResolve: true,
    );
    gh.lazySingleton<_i313.AppRouter>(() => appModule.appRouter);
    gh.lazySingleton<_i558.FlutterSecureStorage>(() => appModule.secureStorage);
    gh.lazySingleton<_i800.LessonLocalDataSource>(
        () => _i800.LessonLocalDataSourceImpl());
    gh.lazySingleton<_i435.LevelLocalDataSource>(
        () => _i435.LevelLocalDataSourceImpl());
    gh.lazySingleton<_i155.LessonRepository>(
        () => _i1023.LessonRepositoryImpl(gh<_i800.LessonLocalDataSource>()));
    gh.factory<_i932.NetworkInfo>(() => _i932.NetworkInfoImpl());
    gh.lazySingleton<_i172.OnboardingLocalDataSource>(() =>
        _i172.OnboardingLocalDataSourceImpl(gh<_i460.SharedPreferences>()));
    gh.lazySingleton<_i808.OnboardingRepository>(() =>
        _i1035.OnboardingRepositoryImpl(gh<_i172.OnboardingLocalDataSource>()));
    gh.factory<_i535.SecureStorageService>(
        () => _i535.SecureStorageService(gh<_i558.FlutterSecureStorage>()));
    gh.lazySingleton<_i951.LevelRepository>(
        () => _i918.LevelRepositoryImpl(gh<_i435.LevelLocalDataSource>()));
    gh.lazySingleton<_i811.AuthLocalDataSource>(() =>
        _i811.AuthLocalDataSourceImpl(
            gh<_i979.Box<_i1021.UserModel>>(instanceName: 'userBox')));
    gh.factory<_i1042.GetLessons>(
        () => _i1042.GetLessons(gh<_i155.LessonRepository>()));
    gh.factory<_i731.SaveLessons>(
        () => _i731.SaveLessons(gh<_i155.LessonRepository>()));
    gh.factory<_i128.DashboardRemoteDataSource>(
        () => _i128.DashboardRemoteDataSourceImpl(dio: gh<_i361.Dio>()));
    gh.factory<_i562.LessonNotifier>(() => _i562.LessonNotifier(
          gh<_i1042.GetLessons>(),
          gh<_i731.SaveLessons>(),
        ));
    gh.factory<_i292.GetOnboardingCompleted>(
        () => _i292.GetOnboardingCompleted(gh<_i808.OnboardingRepository>()));
    gh.factory<_i771.SetOnboardingCompleted>(
        () => _i771.SetOnboardingCompleted(gh<_i808.OnboardingRepository>()));
    gh.factory<_i722.SaveSelectedLevel>(
        () => _i722.SaveSelectedLevel(gh<_i951.LevelRepository>()));
    gh.factory<_i461.GetLevels>(
        () => _i461.GetLevels(gh<_i951.LevelRepository>()));
    gh.factory<_i488.AuthRepository>(
        () => _i263.AuthRepositoryImpl(gh<_i811.AuthLocalDataSource>()));
    gh.factory<_i242.OnboardingNotifier>(() => _i242.OnboardingNotifier(
          gh<_i292.GetOnboardingCompleted>(),
          gh<_i771.SetOnboardingCompleted>(),
        ));
    gh.factory<_i123.LevelNotifier>(() => _i123.LevelNotifier(
          gh<_i461.GetLevels>(),
          gh<_i722.SaveSelectedLevel>(),
        ));
    gh.factory<_i460.GetLoggedInUser>(
        () => _i460.GetLoggedInUser(gh<_i488.AuthRepository>()));
    gh.factory<_i1018.LogoutUser>(
        () => _i1018.LogoutUser(gh<_i488.AuthRepository>()));
    gh.factory<_i838.LoginUser>(
        () => _i838.LoginUser(gh<_i488.AuthRepository>()));
    gh.factory<_i883.AuthNotifier>(() => _i883.AuthNotifier(
          gh<_i838.LoginUser>(),
          gh<_i460.GetLoggedInUser>(),
          gh<_i1018.LogoutUser>(),
        ));
    return this;
  }
}

class _$AppModule extends _i109.AppModule {}

class _$DioModule extends _i109.DioModule {}
