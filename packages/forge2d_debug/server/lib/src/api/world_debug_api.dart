import 'package:forge2d/forge2d.dart';
import 'package:forge2d_debug_protocol/forge2d_debug_protocol.dart';
import 'package:forge2d_debug_server/forge2d_debug_server.dart';

class WorldDebugApi {
  static List<String> getWorldIds() {
    return WorldDebugRegistry.instance.worlds.keys.toList();
  }

  static DebugWorld? getWorld(String id) {
    final world = WorldDebugRegistry.instance.worlds[id];
    if (world == null) {
      return null;
    }
    final aabb = Aabb(Vector2.all(-1000), Vector2.all(1000));
    final shapes = world.overlapAabb(aabb);
    final bodyVsShapes = <Body, List<Shape>>{};
    for (final shape in shapes) {
      final body = shape.body;
      if (bodyVsShapes.containsKey(body)) {
        continue;
      }
      bodyVsShapes[body] = body.shapes;
    }

    final debugBodies = bodyVsShapes.keys.map((body) {
      final geometries = bodyVsShapes[body]!.map((s) => _mapShape(s)).toList();
      return DebugBody(
        position: body.position,
        geometries: geometries,
        angle: body.angle,
        linearyVelocity: body.linearVelocity,
        angularVelocity: body.angularVelocity,
      );
    }).toList();

    return DebugWorld(id: id, bodies: debugBodies);
  }

  static DebugGeometry _mapShape(Shape shape) {
    final g = shape.geometry;
    switch (g) {
      case Circle():
        return DebugGeometry.circle(radius: g.radius, center: g.center);
      case Capsule():
        return DebugGeometry.capsule(
          center1: g.center1,
          center2: g.center2,
          radius: g.radius,
        );
      case Segment():
        return DebugGeometry.segment(point1: g.point1, point2: g.point2);
      case Polygon():
        return DebugGeometry.polygon(
          radius: g.radius,
          rotation: g.rotation,
          halfHeight: g.halfHeight,
          halfWidth: g.halfWidth,
          center: g.center,
          points: g.points,
        );
    }
  }
}
