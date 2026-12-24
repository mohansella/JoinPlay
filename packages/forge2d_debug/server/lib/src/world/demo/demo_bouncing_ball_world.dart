import 'dart:async';

import 'package:forge2d/forge2d.dart';
import 'package:forge2d_debug_server/src/world/world_debug_registry.dart';

class DemoBouncingBallWorld {
  static String worldId = 'demo';

  static void createDemoWorld() {
    if (WorldDebugRegistry.instance.worlds.containsKey(worldId)) {
      return;
    }
    final world = _createDemoWorld();
    WorldDebugRegistry.instance.register(worldId, world);

    Timer.periodic(const Duration(milliseconds: 16), (_) {
      world.step(1 / 60);
    });
  }

  static World _createDemoWorld() {
    final world = World(gravity: Vector2.zero());

    final ball = world.createBody(
      BodyDef(type: .dynamic, position: Vector2.zero()),
    );
    ball.linearVelocity = Vector2(10, 10);
    ball.createShape(
      Circle(radius: 20),
      ShapeDef(material: SurfaceMaterial(restitution: 1.0, friction: 0.0)),
    );

    final rightWall = world.createBody(BodyDef(position: Vector2(100, 0)));
    rightWall.createShape(
      Segment(point1: Vector2(0, 100), point2: Vector2(0, -100)),
    );

    final leftWall = world.createBody(BodyDef(position: Vector2(0, -100)));
    leftWall.createShape(
      Segment(point1: Vector2(0, 100), point2: Vector2(0, -100)),
    );

    final topWall = world.createBody(BodyDef(position: Vector2(0, 100)));
    topWall.createShape(
      Segment(point1: Vector2(100, 0), point2: Vector2(-100, 0)),
    );

    final bottomWall = world.createBody(BodyDef(position: Vector2(0, -100)));
    bottomWall.createShape(
      Segment(point1: Vector2(100, 0), point2: Vector2(-100, 0)),
    );

    return world;
  }
}
