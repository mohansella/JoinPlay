import 'package:forge2d/forge2d.dart';
import 'package:joinplay_common/src/engine/world/debug/world_debugger.dart';

class CommonInit {
  static Future<void> initialize() async {
    print('initalizing forge 2d');
    await initializeForge2D();
    WorldDebugger.serve();
  }
}
