import 'package:forge2d_debug_server/forge2d_debug_server.dart';

class AppInit {
  static Future<void> initialize() async {
    WorldDebugServer.serve(webRootDirectory: 'assets/forge2d_debug_client');
  }
}
