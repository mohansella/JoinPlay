import 'dart:io';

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
      request.response
        ..statusCode = HttpStatus.ok
        ..headers.contentType = .text
        ..write('Hello world');
      await request.response.close();
    }
  }
}
