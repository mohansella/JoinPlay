// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../src/forg2d_debug_protocols.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DebugWorld _$DebugWorldFromJson(Map<String, dynamic> json) => _DebugWorld(
  id: json['id'] as String,
  bodies: (json['bodies'] as List<dynamic>)
      .map((e) => DebugBody.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DebugWorldToJson(_DebugWorld instance) =>
    <String, dynamic>{'id': instance.id, 'bodies': instance.bodies};

_DebugBody _$DebugBodyFromJson(Map<String, dynamic> json) => _DebugBody(
  position: const Vector2Converter().fromJson(json['position'] as List<double>),
  angle: (json['angle'] as num).toDouble(),
  linearyVelocity: const Vector2Converter().fromJson(
    json['linearyVelocity'] as List<double>,
  ),
  angularVelocity: (json['angularVelocity'] as num).toDouble(),
  geometries: (json['geometries'] as List<dynamic>)
      .map((e) => DebugGeometry.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DebugBodyToJson(
  _DebugBody instance,
) => <String, dynamic>{
  'position': const Vector2Converter().toJson(instance.position),
  'angle': instance.angle,
  'linearyVelocity': const Vector2Converter().toJson(instance.linearyVelocity),
  'angularVelocity': instance.angularVelocity,
  'geometries': instance.geometries,
};

_DebugWorldShapeCapsule _$DebugWorldShapeCapsuleFromJson(
  Map<String, dynamic> json,
) => _DebugWorldShapeCapsule(
  center1: const Vector2Converter().fromJson(json['center1'] as List<double>),
  center2: const Vector2Converter().fromJson(json['center2'] as List<double>),
  radius: (json['radius'] as num).toDouble(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$DebugWorldShapeCapsuleToJson(
  _DebugWorldShapeCapsule instance,
) => <String, dynamic>{
  'center1': const Vector2Converter().toJson(instance.center1),
  'center2': const Vector2Converter().toJson(instance.center2),
  'radius': instance.radius,
  'runtimeType': instance.$type,
};

_DebugWorldShapeCircle _$DebugWorldShapeCircleFromJson(
  Map<String, dynamic> json,
) => _DebugWorldShapeCircle(
  radius: (json['radius'] as num).toDouble(),
  center: const Vector2Converter().fromJson(json['center'] as List<double>),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$DebugWorldShapeCircleToJson(
  _DebugWorldShapeCircle instance,
) => <String, dynamic>{
  'radius': instance.radius,
  'center': const Vector2Converter().toJson(instance.center),
  'runtimeType': instance.$type,
};

_DebugWorldShapePolygon _$DebugWorldShapePolygonFromJson(
  Map<String, dynamic> json,
) => _DebugWorldShapePolygon(
  radius: (json['radius'] as num).toDouble(),
  rotation: (json['rotation'] as num?)?.toDouble(),
  halfHeight: (json['halfHeight'] as num?)?.toDouble(),
  halfWidth: (json['halfWidth'] as num?)?.toDouble(),
  center: _$JsonConverterFromJson<List<double>, Vector2>(
    json['center'],
    const Vector2Converter().fromJson,
  ),
  points: (json['points'] as List<dynamic>?)
      ?.map((e) => const Vector2Converter().fromJson(e as List<double>))
      .toList(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$DebugWorldShapePolygonToJson(
  _DebugWorldShapePolygon instance,
) => <String, dynamic>{
  'radius': instance.radius,
  'rotation': instance.rotation,
  'halfHeight': instance.halfHeight,
  'halfWidth': instance.halfWidth,
  'center': _$JsonConverterToJson<List<double>, Vector2>(
    instance.center,
    const Vector2Converter().toJson,
  ),
  'points': instance.points?.map(const Vector2Converter().toJson).toList(),
  'runtimeType': instance.$type,
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);

_DebugWorldShapeSegment _$DebugWorldShapeSegmentFromJson(
  Map<String, dynamic> json,
) => _DebugWorldShapeSegment(
  point1: const Vector2Converter().fromJson(json['point1'] as List<double>),
  point2: const Vector2Converter().fromJson(json['point2'] as List<double>),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$DebugWorldShapeSegmentToJson(
  _DebugWorldShapeSegment instance,
) => <String, dynamic>{
  'point1': const Vector2Converter().toJson(instance.point1),
  'point2': const Vector2Converter().toJson(instance.point2),
  'runtimeType': instance.$type,
};
