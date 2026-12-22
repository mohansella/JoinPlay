import 'dart:collection';

import 'package:forge2d/forge2d.dart';

class WorldDebugRegistry {
  static final instance = WorldDebugRegistry();

  Map<String, World> get worlds => UnmodifiableMapView(_worlds);

  final _worlds = <String, World>{};

  World? get(String id) {
    return _worlds[id];
  }

  void register(String id, World value) {
    if (_worlds.containsKey(id)) {
      throw AssertionError('world:$id already present');
    }
    _worlds[id] = value;
  }

  void unregister(String id) {
    _worlds.remove(id);
  }
}
