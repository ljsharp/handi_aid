import 'package:auto_route/auto_route.dart';
import 'package:handi_ai/core/config/app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: WelcomeRoute.page),
    AutoRoute(page: InitRoute.page, initial: true),
    AutoRoute(page: LoginPage.page),
    AutoRoute(page: DashboardRoute.page),
    AutoRoute(page: LevelSelectorPage.page),
    AutoRoute(page: LessonListPage.page),
    AutoRoute(page: LessonDetailPage.page),
    AutoRoute(page: DeafblindPage.page),
    AutoRoute(page: SignToTextPage.page),
    AutoRoute(page: SpeechToSignPage.page),
  ];
}
