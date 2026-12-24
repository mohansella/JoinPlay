import 'dart:io';

import 'package:forge2d_debug_server/forge2d_debug_server.dart';

void main(List<String> arguments) async {
  WorldDebugServer.serve(webRootDirectory: '../../packages/forge2d_debug/client/build/web');
  final server = await HttpServer.bind(InternetAddress.anyIPv4, 8080);
  await for (final request in server) {
    print('host:${request.headers.host} url:${request.uri}');
    final response = request.response;
    response.write('Hello from server');
    response.close();
  }
}
