import 'package:go_router/go_router.dart';
import 'package:join_play/common/widget/box2d_debug_widget.dart';
import 'package:join_play/pages/pages.dart';
import 'package:material_ui/material_ui.dart';

class Box2dPage extends StatefulWidget {
  const Box2dPage({super.key});

  @override
  State<Box2dPage> createState() => _Box2dPageState();

  static GoRoute goRoute() {
    return GoRoute(
      name: Pages.debugBox2d.name,
      path: Pages.debugBox2d.path,
      builder: (_, _) => Box2dPage(),
    );
  }
}

class _Box2dPageState extends State<Box2dPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Box2dDebugWidget());
  }
}
