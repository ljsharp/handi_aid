import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:handi_ai/core/config/app_router.dart';
import 'package:handi_ai/core/config/injectable_config.dart';
import 'package:handi_ai/core/hive/hive_box_opener.dart';
import 'package:handi_ai/core/hive/hive_key_manager.dart';
import 'package:handi_ai/core/hive/hive_register_adapters.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:responsive_builder/responsive_builder.dart';

Future<void> _initializeApp() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load();

  await Hive.initFlutter();

  final key = await HiveKeyManager.getEncryptionKey();
  HiveBoxOpener.encryptionKey = key;

  HiveRegisterAdapters.registerAdapters();

  await configureDependencies();
}

void main() async {
  await _initializeApp();
  runApp(ProviderScope(child: HandiAiApp()));
}

class HandiAiApp extends StatelessWidget {
  HandiAiApp({super.key});

  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return ResponsiveApp(
      builder: (context) {
        return ResponsiveBuilder(
          builder: (context, sizeInfo) {
            return ScreenUtilInit(
              designSize: sizeInfo.isMobile
                  ? const Size(375, 812)
                  : const Size(800, 1280),
              useInheritedMediaQuery: true,
              minTextAdapt: true,
              ensureScreenSize: true,
              splitScreenMode: true,
              builder: (_, __) => MaterialApp.router(
                title: 'HandiAi App',
                debugShowCheckedModeBanner: false,
                routeInformationParser: _appRouter.defaultRouteParser(),
                routerDelegate: _appRouter.delegate(),
                theme: ThemeData(
                  brightness: Brightness.light,
                  scaffoldBackgroundColor: const Color(
                    0xFFF8F8F5,
                  ), // background-light
                  primaryColor: const Color(0xFFFFD900), // primary / yellow
                  colorScheme: ColorScheme.fromSwatch().copyWith(
                    secondary: const Color(0xFFD4AF37),
                  ),
                  textTheme: GoogleFonts.plusJakartaSansTextTheme(
                    Theme.of(context).textTheme.apply(
                      bodyColor: const Color(0xFF333333), // text-light
                      displayColor: const Color(0xFF333333),
                    ),
                  ),
                ),
                // darkTheme: ThemeData(
                //   brightness: Brightness.dark,
                //   scaffoldBackgroundColor: const Color(
                //     0xFF23200F,
                //   ), // background-dark
                //   primaryColor: const Color(0xFFFFD900),
                //   textTheme: GoogleFonts.plusJakartaSansTextTheme(
                //     Theme.of(context).textTheme.apply(
                //       bodyColor: const Color(0xFFF8F8F5), // text-dark
                //       displayColor: const Color(0xFFF8F8F5),
                //     ),
                //   ),
                // ),
                // themeMode: ThemeMode.system,
                builder: (context, widget) => widget!,
              ),
            );
          },
        );
      },
    );
  }
}
