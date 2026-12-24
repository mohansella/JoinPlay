import 'dart:io';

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
    final handler = Pipeline().addHandler(
      _buildStaticHandler(webRootDirectory),
    );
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
}
