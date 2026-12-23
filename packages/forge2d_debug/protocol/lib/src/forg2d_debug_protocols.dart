import 'package:forge2d/forge2d.dart';
import 'package:forge2d_debug_protocol/src/serialize/vector2_converter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part '../generated/src/forg2d_debug_protocols.freezed.dart';
part '../generated/src/forg2d_debug_protocols.g.dart';

@freezed
abstract class DebugWorld with _$DebugWorld {
  const factory DebugWorld({
    required String id,
    required List<DebugBody> bodies,
  }) = _DebugWorld;

  factory DebugWorld.fromJson(Map<String, Object?> json) =>
      _$DebugWorldFromJson(json);
}

@freezed
abstract class DebugBody with _$DebugBody {
  const factory DebugBody({
    @Vector2Converter() required Vector2 position,
    required double angle,
    @Vector2Converter() required Vector2 linearyVelocity,
    @Vector2Converter() required double angularVelocity,
    required List<DebugGeometry> geometries,
  }) = _DebugBody;

  factory DebugBody.fromJson(Map<String, Object?> json) =>
      _$DebugBodyFromJson(json);
}

abstract class DebugGeometryCapsule {
  Vector2 get center1;
  Vector2 get center2;
  double get radius;
}

abstract class DebugGeometryCircle {
  double get radius;
  Vector2 get center;
}

abstract class DebugGeometryPolygon {
  double get radius;
  double? get rotation;
  double? get halfHeight;
  double? get halfWidth;
  Vector2? get center;
  List<Vector2>? get points;
}

abstract class DebugGeometrySegment {
  Vector2 get point1;
  Vector2 get point2;
}

@freezed
abstract class DebugGeometry with _$DebugGeometry {
  @Implements<DebugGeometryCapsule>()
  const factory DebugGeometry.capsule({
    @Vector2Converter() required Vector2 center1,
    @Vector2Converter() required Vector2 center2,
    required double radius,
  }) = _DebugWorldShapeCapsule;

  @Implements<DebugGeometryCircle>()
  const factory DebugGeometry.circle({
    required double radius,
    @Vector2Converter() required Vector2 center,
  }) = _DebugWorldShapeCircle;

  @Implements<DebugGeometryPolygon>()
  const factory DebugGeometry.polygon({
    required double radius,
    double? rotation,
    double? halfHeight,
    double? halfWidth,
    @Vector2Converter() Vector2? center,
    @Vector2Converter() List<Vector2>? points,
  }) = _DebugWorldShapePolygon;

  const factory DebugGeometry.segment({
    @Vector2Converter() required Vector2 point1,
    @Vector2Converter() required Vector2 point2,
  }) = _DebugWorldShapeSegment;

  factory DebugGeometry.fromJson(Map<String, Object?> json) =>
      _$DebugGeometryFromJson(json);
}
