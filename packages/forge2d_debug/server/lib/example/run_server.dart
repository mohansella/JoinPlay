import 'package:forge2d_debug_server/forge2d_debug_server.dart';

void main(List<String> arguments) {
  WorldDebugServer.serve(webRootDirectory: arguments[0]);
}
