import 'package:get_it/get_it.dart';
import 'package:handi_ai/core/config/injectable_config.config.dart';
import 'package:handi_ai/feature/auth/data/models/user_model.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';

/// Global Service Locator instance for dependency injection.
/// This follows the singleton pattern to provide access throughout the app.
final getIt = GetIt.instance;

@InjectableInit(
  // initializerName: r'$initGetIt',
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
Future<void> configureDependencies() async {
  await getIt.init();

  var userBox = await Hive.openBox<UserModel>('userBox');

  getIt.registerSingleton<Box<UserModel>>(userBox, instanceName: 'userBox');

  await getIt.allReady();
}
