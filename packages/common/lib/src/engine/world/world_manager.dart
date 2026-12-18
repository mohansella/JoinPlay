import 'dart:collection';

import 'package:forge2d/forge2d.dart';

class WorldManager {
  static Set<World> get worlds => UnmodifiableSetView(_worlds);

  static final _worlds = <World>{};

  static void register(World world) {
    _worlds.add(world);
  }

  static void unregister(World world) {
    _worlds.remove(world);
  }
}
