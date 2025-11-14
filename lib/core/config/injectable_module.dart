import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:handi_ai/core/config/injectable_config.dart';
import 'package:handi_ai/core/constants.dart';
import 'package:handi_ai/core/services/secure_storage_service.dart';
import 'package:injectable/injectable.dart';
import 'package:handi_ai/core/config/app_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class AppModule {
  @lazySingleton
  AppRouter get appRouter => AppRouter();

  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();

  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();
}

@module
abstract class DioModule {
  @preResolve
  Future<Dio> get dio async {
    final dio = Dio(
      BaseOptions(
        baseUrl: dotenv.env['API_BASE_URL']!,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );

    dio.interceptors.add(_createInterceptorWrapper());
    return dio;
  }

  InterceptorsWrapper _createInterceptorWrapper() {
    return InterceptorsWrapper(
      onRequest: _onRequestInterceptor,
      onError: _onErrorInterceptor,
    );
  }

  Future<void> _onRequestInterceptor(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final secureStorageService = getIt<SecureStorageService>();
    final userJson = await secureStorageService.read(Constants.authUserKey);

    // if (userJson != null) {
    //   final user = UserModel.fromJson(jsonDecode(userJson));
    //   options.headers['Authorization'] = 'Bearer ${user.token ?? ''}';
    //   log(
    //     'Adding user token: ${user.token ?? ''}, api url: ${options.uri.path} to request headers',
    //     name: 'DioModule',
    //   );
    // }

    try {
      if (options.data != null) {
        if (options.data is FormData) {
          final formDataMap = {
            for (var entry in (options.data as FormData).fields)
              entry.key: entry.value,
          };
          log("📤 Payload (FormData): ${jsonEncode(formDataMap)}");
        } else {
          log("📤 Payload: ${jsonEncode(options.data)}");
        }
      }
    } catch (e) {
      log("⚠️ Payload logging error: $e");
    }

    handler.next(options);
  }

  Future<void> _onErrorInterceptor(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    log(
      'API Error: ${error.response?.statusCode} ${error.requestOptions.uri}',
      name: 'DioModule',
      error: error.message,
      stackTrace: error.stackTrace,
    );

    if (error.response?.statusCode == 401) {
      log('Token expired, redirecting to login page.', name: 'DioModule');
    }

    handler.next(error);
  }
}
