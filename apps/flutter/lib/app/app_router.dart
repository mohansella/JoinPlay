import 'package:go_router/go_router.dart';
import 'package:join_play/pages/debug/box2d_page.dart';
import 'package:join_play/pages/index/landing_page.dart';
import 'package:join_play/pages/pages.dart';

class AppRouter {
  static GoRouter getConfig() {
    GoRouter.optionURLReflectsImperativeAPIs = true;
    return GoRouter(
      initialLocation: Pages.landing.path,
      routes: [LandingPage.goRoute(), Box2dPage.goRoute()],
    );
  }
}
