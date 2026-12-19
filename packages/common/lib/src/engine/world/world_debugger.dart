import 'dart:convert';
import 'dart:io';

import 'package:joinplay_common/src/engine/world/world_registry.dart';

class WorldDebugger {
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
      switch (request.uri.path) {
        case '/worlds':
          request.response
            ..statusCode = HttpStatus.ok
            ..headers.contentType = .json
            ..write(jsonEncode(WorldRegistry.instance.worlds.keys.toList()));
          break;
        default:
          request.response
            ..statusCode = HttpStatus.ok
            ..headers.contentType = .text
            ..write('WorldDebugger');
      }
      await request.response.close();
    }
  }
}
