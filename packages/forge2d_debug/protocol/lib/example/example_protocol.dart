import 'package:forge2d/forge2d.dart';
import 'package:forge2d_debug_protocol/forge2d_debug_protocol.dart';

void main() {
  final info = DebugGeometry.circle(radius: 10, center: Vector2.zero());
  print(info.runtimeType);
}
