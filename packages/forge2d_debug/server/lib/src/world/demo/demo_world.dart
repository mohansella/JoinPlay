import 'package:forge2d/forge2d.dart';
import 'package:forge2d_debug_server/src/world/world_debug_registry.dart';

class DemoWorld {
  static String worldId = 'demo';

  static void createDemoWorld() {
    if (WorldDebugRegistry.instance.worlds.containsKey(worldId)) {
      return;
    }
    final world = _createDemoWorld();
    world
        .createBody(BodyDef(position: Vector2.zero()))
        .createShape(Circle(radius: 20));
    WorldDebugRegistry.instance.register(worldId, world);
  }

  static World _createDemoWorld() {
    final world = World();
    return world;
  }
}
