import 'dart:convert';
import 'dart:io';

import 'package:forge2d/forge2d.dart';
import 'package:forge2d_debug_server/src/world/demo/demo_world.dart';
import 'package:forge2d_debug_server/src/world/world_debug_registry.dart';

class WorldDebugServer {
  static bool _initialized = false;
  static void serve() {
    if (!_initialized) {
      _startServer();
      _initialized = true;
    }
  }

  static void _startServer() async {
    final socket = await ServerSocket.bind(InternetAddress.loopbackIPv4, 13011);
    final server = HttpServer.listenOn(socket);
    await for (final request in server) {
      try {
        switch (request.uri.path) {
          case '/worlds':
            _handleWorlds(request);
            break;
          case '/world':
            _handleWorld(request);
            break;
          default:
            _handleDefault(request);
        }
      } catch (_) {
        request.response.statusCode = HttpStatus.internalServerError;
        rethrow;
      } finally {
        await request.response.close();
      }
    }
  }

  static void _handleDefault(HttpRequest request) {
    request.response
      ..statusCode = HttpStatus.ok
      ..headers.contentType = .text
      ..write('WorldDebugger');
  }

  static void _handleWorld(HttpRequest request) {
    final response = request.response;
    final worldId = request.uri.queryParameters['id'];
    if (worldId == null) {
      response.statusCode = HttpStatus.badRequest;
      return;
    }
    if (worldId == DemoWorld.worldId) {
      DemoWorld.createDemoWorld();
    }
    final world = WorldDebugRegistry.instance.get(worldId);
    if (world == null) {
      response.statusCode = HttpStatus.notFound;
      return;
    }

    final aabb = Aabb(Vector2.all(-1000), Vector2.all(1000));
    final objects = world.overlapAabb(aabb);
    response.write(jsonEncode(objects.map((obj) => _encode(obj)).toList()));
    response.statusCode = HttpStatus.ok;
  }

  static void _handleWorlds(HttpRequest request) {
    request.response
      ..statusCode = HttpStatus.ok
      ..headers.contentType = .json
      ..write(jsonEncode(WorldDebugRegistry.instance.worlds.keys.toList()));
  }

  static String _encode(Shape shape) {
    return shape.toString();
  }
}
