import 'package:go_router/go_router.dart';

enum Pages {
  landing('/landing', 'Join Play'),
  debugBox2d('/debug/box2d', 'Box2D Renderer');

  final String path;
  final String text;
  const Pages(this.path, this.text);
}

class PageGoRoute extends GoRoute {
  PageGoRoute({required this.page, super.builder})
    : super(name: page.text, path: page.path);
  final Pages page;
}
