import 'dart:convert';
import 'dart:io';

import 'package:forge2d_debug_server/src/api/world_debug_api.dart';
import 'package:forge2d_debug_server/src/world/demo/demo_bouncing_ball_world.dart';

class WorldDebugServer {
  static const debugPort = 13011;
  static bool _initialized = false;
  static void serve({required String webRootDirectory}) {
    if (!_initialized) {
      _initialized = true;
      _startDemoWorlds();
      _startServer(webRootDirectory: webRootDirectory);
    }
  }

  static void _startServer({
    required String webRootDirectory,
    int debugPort = WorldDebugServer.debugPort,
  }) async {
    final socket = await ServerSocket.bind(
      InternetAddress.loopbackIPv4,
      debugPort,
    );
    final server = HttpServer.listenOn(socket);
    print(File(webRootDirectory).absolute.path);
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
    final debugWorld = WorldDebugApi.getWorld(worldId);
    if (debugWorld == null) {
      response.statusCode = HttpStatus.notFound;
      return;
    }
    response.statusCode = HttpStatus.ok;
    response.headers.contentType = .json;
    response.write(jsonEncode(debugWorld.toJson()));
  }

  static void _handleWorlds(HttpRequest request) {
    request.response
      ..statusCode = HttpStatus.ok
      ..headers.contentType = .json
      ..write(jsonEncode(WorldDebugApi.getWorldIds()));
  }

  static void _startDemoWorlds() {
    DemoBouncingBallWorld.createDemoWorld();
  }
}
