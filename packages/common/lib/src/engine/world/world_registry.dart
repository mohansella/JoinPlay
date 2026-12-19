import 'dart:collection';

import 'package:forge2d/forge2d.dart';

class WorldRegistry {
  static final instance = WorldRegistry();

  Map<String, World> get worlds => UnmodifiableMapView(_worlds);

  final _worlds = <String, World>{};

  void register(String key, World value) {
    _worlds[key] = value;
  }

  void unregister(String key) {
    _worlds.remove(key);
  }
}
