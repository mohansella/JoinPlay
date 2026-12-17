import 'package:go_router/go_router.dart';
import 'package:join_play/pages/pages.dart';
import 'package:material_ui/material_ui.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(
          onPressed: () => context.goNamed(Pages.debugBox2d.name),
          child: Text('Debug Box2d'),
        ),
      ),
    );
  }

  static GoRoute goRoute() {
    return GoRoute(
      name: Pages.landing.name,
      path: Pages.landing.path,
      builder: (_, _) => LandingPage(),
    );
  }
}
