import 'dart:convert';
import 'dart:io';

import 'package:forge2d_debug_server/src/api/world_debug_api.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_static/shelf_static.dart' as shelf_static;
import 'package:forge2d_debug_server/src/world/demo/demo_bouncing_ball_world.dart';

class WorldDebugServer {
  static const debugPort = 13011;
  static bool _initialized = false;
  static void serve({required String webRootDirectory}) {
    if (!_initialized) {
      _initialized = true;
      _startDemoWorlds();
      _startServer(webRootDirectory);
    }
  }

  static void _startServer(
    String webRootDirectory, {
    int debugPort = WorldDebugServer.debugPort,
  }) async {
    final handler = Pipeline()
        .addMiddleware(_apiMiddlewhere)
        .addHandler(_buildStaticHandler(webRootDirectory));
    final server = await shelf_io.serve(handler, '0.0.0.0', debugPort);
    server.autoCompress = true;
    print('Serving at http://${server.address.host}:${server.port}');
  }

  static void _startDemoWorlds() {
    DemoBouncingBallWorld.createDemoWorld();
  }

  static _buildStaticHandler(String webRootDirectory) {
    final absWebRootPath = File(webRootDirectory).absolute.path;
    print('servering web root: $absWebRootPath');
    return shelf_static.createStaticHandler(
      absWebRootPath,
      defaultDocument: 'index.html',
    );
  }

  static Handler _apiMiddlewhere(Handler innerHandler) {
    return (Request request) async {
      final segments = request.url.pathSegments;
      if (segments.length == 2 && segments[0] == 'api') {
        final response = await _handleApiRequest(segments[1], request);
        if (response != null) {
          return response;
        }
      }
      return innerHandler(request);
    };
  }

  static Future<Response?> _handleApiRequest(
    String method,
    Request request,
  ) async {
    switch (method) {
      case 'world':
        return _handleWorldApi(request);
      case 'worlds':
        return _handleWorldsApi(request);
      default:
        return null;
    }
  }

  static Future<Response?> _handleWorldApi(Request request) async {
    final worldId = request.url.queryParameters['id'];
    if (worldId == null) {
      return Response(HttpStatus.badRequest);
    }
    final world = WorldDebugApi.getWorld(worldId);
    if (world == null) {
      return Response(HttpStatus.notFound);
    }
    return _jsonResponse(jsonEncode(world.toJson()));
  }

  static Future<Response?> _handleWorldsApi(Request request) async {
    return _jsonResponse(jsonEncode(WorldDebugApi.getWorldIds()));
  }

  static Response _jsonResponse(Object body, {int statusCode = 200}) {
    return Response(
      statusCode,
      body: body,
      headers: {HttpHeaders.contentTypeHeader: ContentType.json.toString()},
    );
  }
}
