// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../../src/forg2d_debug_protocols.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DebugWorld {

 String get id; List<DebugBody> get bodies;
/// Create a copy of DebugWorld
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebugWorldCopyWith<DebugWorld> get copyWith => _$DebugWorldCopyWithImpl<DebugWorld>(this as DebugWorld, _$identity);

  /// Serializes this DebugWorld to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DebugWorld;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DebugWorld&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.bodies, _this.bodies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DebugWorld;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.bodies));
}

@override
String toString() {
  final _this = this as DebugWorld;
  return 'DebugWorld(id: ${_this.id}, bodies: ${_this.bodies})';
}


}

/// @nodoc
abstract mixin class $DebugWorldCopyWith<$Res>  {
  factory $DebugWorldCopyWith(DebugWorld value, $Res Function(DebugWorld) _then) = _$DebugWorldCopyWithImpl;
@useResult
$Res call({
 String id, List<DebugBody> bodies
});




}
/// @nodoc
class _$DebugWorldCopyWithImpl<$Res>
    implements $DebugWorldCopyWith<$Res> {
  _$DebugWorldCopyWithImpl(this._self, this._then);

  final DebugWorld _self;
  final $Res Function(DebugWorld) _then;

/// Create a copy of DebugWorld
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? bodies = null,}) {
  return _then(DebugWorld(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bodies: null == bodies ? _self.bodies : bodies // ignore: cast_nullable_to_non_nullable
as List<DebugBody>,
  ));
}

}


/// Adds pattern-matching-related methods to [DebugWorld].
extension DebugWorldPatterns on DebugWorld {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DebugWorld value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DebugWorld() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DebugWorld value)  $default,){
final _that = this;
switch (_that) {
case _DebugWorld():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DebugWorld value)?  $default,){
final _that = this;
switch (_that) {
case _DebugWorld() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  List<DebugBody> bodies)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DebugWorld() when $default != null:
return $default(_that.id,_that.bodies);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  List<DebugBody> bodies)  $default,) {final _that = this;
switch (_that) {
case _DebugWorld():
return $default(_that.id,_that.bodies);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  List<DebugBody> bodies)?  $default,) {final _that = this;
switch (_that) {
case _DebugWorld() when $default != null:
return $default(_that.id,_that.bodies);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DebugWorld implements DebugWorld {
  const _DebugWorld({required this.id, required  List<DebugBody> bodies}): _bodies = bodies;
  factory _DebugWorld.fromJson(Map<String, dynamic> json) => _$DebugWorldFromJson(json);

@override final  String id;
 final  List<DebugBody> _bodies;
@override List<DebugBody> get bodies {
  if (_bodies is EqualUnmodifiableListView) return _bodies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bodies);
}


/// Create a copy of DebugWorld
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebugWorldCopyWith<_DebugWorld> get copyWith => __$DebugWorldCopyWithImpl<_DebugWorld>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DebugWorldToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebugWorld&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.bodies, _bodies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_bodies));
}

@override
String toString() {
    return 'DebugWorld(id: $id, bodies: $bodies)';
}


}

/// @nodoc
abstract mixin class _$DebugWorldCopyWith<$Res> implements $DebugWorldCopyWith<$Res> {
  factory _$DebugWorldCopyWith(_DebugWorld value, $Res Function(_DebugWorld) _then) = __$DebugWorldCopyWithImpl;
@override @useResult
$Res call({
 String id, List<DebugBody> bodies
});




}
/// @nodoc
class __$DebugWorldCopyWithImpl<$Res>
    implements _$DebugWorldCopyWith<$Res> {
  __$DebugWorldCopyWithImpl(this._self, this._then);

  final _DebugWorld _self;
  final $Res Function(_DebugWorld) _then;

/// Create a copy of DebugWorld
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? bodies = null,}) {
  return _then(_DebugWorld(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bodies: null == bodies ? _self._bodies : bodies // ignore: cast_nullable_to_non_nullable
as List<DebugBody>,
  ));
}


}


/// @nodoc
mixin _$DebugBody {

@Vector2Converter() Vector2 get position; double get angle;@Vector2Converter() Vector2 get linearyVelocity;@Vector2Converter() double get angularVelocity; List<DebugGeometry> get geometries;
/// Create a copy of DebugBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebugBodyCopyWith<DebugBody> get copyWith => _$DebugBodyCopyWithImpl<DebugBody>(this as DebugBody, _$identity);

  /// Serializes this DebugBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DebugBody;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DebugBody&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.angle, _this.angle) || other.angle == _this.angle)&&(identical(other.linearyVelocity, _this.linearyVelocity) || other.linearyVelocity == _this.linearyVelocity)&&(identical(other.angularVelocity, _this.angularVelocity) || other.angularVelocity == _this.angularVelocity)&&const DeepCollectionEquality().equals(other.geometries, _this.geometries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DebugBody;
  return Object.hash(runtimeType,_this.position,_this.angle,_this.linearyVelocity,_this.angularVelocity,const DeepCollectionEquality().hash(_this.geometries));
}

@override
String toString() {
  final _this = this as DebugBody;
  return 'DebugBody(position: ${_this.position}, angle: ${_this.angle}, linearyVelocity: ${_this.linearyVelocity}, angularVelocity: ${_this.angularVelocity}, geometries: ${_this.geometries})';
}


}

/// @nodoc
abstract mixin class $DebugBodyCopyWith<$Res>  {
  factory $DebugBodyCopyWith(DebugBody value, $Res Function(DebugBody) _then) = _$DebugBodyCopyWithImpl;
@useResult
$Res call({
@Vector2Converter() Vector2 position, double angle,@Vector2Converter() Vector2 linearyVelocity,@Vector2Converter() double angularVelocity, List<DebugGeometry> geometries
});




}
/// @nodoc
class _$DebugBodyCopyWithImpl<$Res>
    implements $DebugBodyCopyWith<$Res> {
  _$DebugBodyCopyWithImpl(this._self, this._then);

  final DebugBody _self;
  final $Res Function(DebugBody) _then;

/// Create a copy of DebugBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? position = null,Object? angle = null,Object? linearyVelocity = null,Object? angularVelocity = null,Object? geometries = null,}) {
  return _then(DebugBody(
position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Vector2,angle: null == angle ? _self.angle : angle // ignore: cast_nullable_to_non_nullable
as double,linearyVelocity: null == linearyVelocity ? _self.linearyVelocity : linearyVelocity // ignore: cast_nullable_to_non_nullable
as Vector2,angularVelocity: null == angularVelocity ? _self.angularVelocity : angularVelocity // ignore: cast_nullable_to_non_nullable
as double,geometries: null == geometries ? _self.geometries : geometries // ignore: cast_nullable_to_non_nullable
as List<DebugGeometry>,
  ));
}

}


/// Adds pattern-matching-related methods to [DebugBody].
extension DebugBodyPatterns on DebugBody {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DebugBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DebugBody() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DebugBody value)  $default,){
final _that = this;
switch (_that) {
case _DebugBody():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DebugBody value)?  $default,){
final _that = this;
switch (_that) {
case _DebugBody() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@Vector2Converter()  Vector2 position,  double angle, @Vector2Converter()  Vector2 linearyVelocity, @Vector2Converter()  double angularVelocity,  List<DebugGeometry> geometries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DebugBody() when $default != null:
return $default(_that.position,_that.angle,_that.linearyVelocity,_that.angularVelocity,_that.geometries);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@Vector2Converter()  Vector2 position,  double angle, @Vector2Converter()  Vector2 linearyVelocity, @Vector2Converter()  double angularVelocity,  List<DebugGeometry> geometries)  $default,) {final _that = this;
switch (_that) {
case _DebugBody():
return $default(_that.position,_that.angle,_that.linearyVelocity,_that.angularVelocity,_that.geometries);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@Vector2Converter()  Vector2 position,  double angle, @Vector2Converter()  Vector2 linearyVelocity, @Vector2Converter()  double angularVelocity,  List<DebugGeometry> geometries)?  $default,) {final _that = this;
switch (_that) {
case _DebugBody() when $default != null:
return $default(_that.position,_that.angle,_that.linearyVelocity,_that.angularVelocity,_that.geometries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DebugBody implements DebugBody {
  const _DebugBody({@Vector2Converter() required this.position, required this.angle, @Vector2Converter() required this.linearyVelocity, @Vector2Converter() required this.angularVelocity, required  List<DebugGeometry> geometries}): _geometries = geometries;
  factory _DebugBody.fromJson(Map<String, dynamic> json) => _$DebugBodyFromJson(json);

@override@Vector2Converter() final  Vector2 position;
@override final  double angle;
@override@Vector2Converter() final  Vector2 linearyVelocity;
@override@Vector2Converter() final  double angularVelocity;
 final  List<DebugGeometry> _geometries;
@override List<DebugGeometry> get geometries {
  if (_geometries is EqualUnmodifiableListView) return _geometries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_geometries);
}


/// Create a copy of DebugBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebugBodyCopyWith<_DebugBody> get copyWith => __$DebugBodyCopyWithImpl<_DebugBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DebugBodyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebugBody&&(identical(other.position, position) || other.position == position)&&(identical(other.angle, angle) || other.angle == angle)&&(identical(other.linearyVelocity, linearyVelocity) || other.linearyVelocity == linearyVelocity)&&(identical(other.angularVelocity, angularVelocity) || other.angularVelocity == angularVelocity)&&const DeepCollectionEquality().equals(other.geometries, _geometries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,position,angle,linearyVelocity,angularVelocity,const DeepCollectionEquality().hash(_geometries));
}

@override
String toString() {
    return 'DebugBody(position: $position, angle: $angle, linearyVelocity: $linearyVelocity, angularVelocity: $angularVelocity, geometries: $geometries)';
}


}

/// @nodoc
abstract mixin class _$DebugBodyCopyWith<$Res> implements $DebugBodyCopyWith<$Res> {
  factory _$DebugBodyCopyWith(_DebugBody value, $Res Function(_DebugBody) _then) = __$DebugBodyCopyWithImpl;
@override @useResult
$Res call({
@Vector2Converter() Vector2 position, double angle,@Vector2Converter() Vector2 linearyVelocity,@Vector2Converter() double angularVelocity, List<DebugGeometry> geometries
});




}
/// @nodoc
class __$DebugBodyCopyWithImpl<$Res>
    implements _$DebugBodyCopyWith<$Res> {
  __$DebugBodyCopyWithImpl(this._self, this._then);

  final _DebugBody _self;
  final $Res Function(_DebugBody) _then;

/// Create a copy of DebugBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? position = null,Object? angle = null,Object? linearyVelocity = null,Object? angularVelocity = null,Object? geometries = null,}) {
  return _then(_DebugBody(
position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Vector2,angle: null == angle ? _self.angle : angle // ignore: cast_nullable_to_non_nullable
as double,linearyVelocity: null == linearyVelocity ? _self.linearyVelocity : linearyVelocity // ignore: cast_nullable_to_non_nullable
as Vector2,angularVelocity: null == angularVelocity ? _self.angularVelocity : angularVelocity // ignore: cast_nullable_to_non_nullable
as double,geometries: null == geometries ? _self._geometries : geometries // ignore: cast_nullable_to_non_nullable
as List<DebugGeometry>,
  ));
}


}

DebugGeometry _$DebugGeometryFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'capsule':
          return _DebugWorldShapeCapsule.fromJson(
            json
          );
                case 'circle':
          return _DebugWorldShapeCircle.fromJson(
            json
          );
                case 'polygon':
          return _DebugWorldShapePolygon.fromJson(
            json
          );
                case 'segment':
          return _DebugWorldShapeSegment.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'DebugGeometry',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$DebugGeometry {



  /// Serializes this DebugGeometry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DebugGeometry);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DebugGeometry()';
}


}

/// @nodoc
class $DebugGeometryCopyWith<$Res>  {
$DebugGeometryCopyWith(DebugGeometry _, $Res Function(DebugGeometry) __);
}


/// Adds pattern-matching-related methods to [DebugGeometry].
extension DebugGeometryPatterns on DebugGeometry {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _DebugWorldShapeCapsule value)?  capsule,TResult Function( _DebugWorldShapeCircle value)?  circle,TResult Function( _DebugWorldShapePolygon value)?  polygon,TResult Function( _DebugWorldShapeSegment value)?  segment,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DebugWorldShapeCapsule() when capsule != null:
return capsule(_that);case _DebugWorldShapeCircle() when circle != null:
return circle(_that);case _DebugWorldShapePolygon() when polygon != null:
return polygon(_that);case _DebugWorldShapeSegment() when segment != null:
return segment(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _DebugWorldShapeCapsule value)  capsule,required TResult Function( _DebugWorldShapeCircle value)  circle,required TResult Function( _DebugWorldShapePolygon value)  polygon,required TResult Function( _DebugWorldShapeSegment value)  segment,}){
final _that = this;
switch (_that) {
case _DebugWorldShapeCapsule():
return capsule(_that);case _DebugWorldShapeCircle():
return circle(_that);case _DebugWorldShapePolygon():
return polygon(_that);case _DebugWorldShapeSegment():
return segment(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _DebugWorldShapeCapsule value)?  capsule,TResult? Function( _DebugWorldShapeCircle value)?  circle,TResult? Function( _DebugWorldShapePolygon value)?  polygon,TResult? Function( _DebugWorldShapeSegment value)?  segment,}){
final _that = this;
switch (_that) {
case _DebugWorldShapeCapsule() when capsule != null:
return capsule(_that);case _DebugWorldShapeCircle() when circle != null:
return circle(_that);case _DebugWorldShapePolygon() when polygon != null:
return polygon(_that);case _DebugWorldShapeSegment() when segment != null:
return segment(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function(@Vector2Converter()  Vector2 center1, @Vector2Converter()  Vector2 center2,  double radius)?  capsule,TResult Function( double radius, @Vector2Converter()  Vector2 center)?  circle,TResult Function( double radius,  double? rotation,  double? halfHeight,  double? halfWidth, @Vector2Converter()  Vector2? center, @Vector2Converter()  List<Vector2>? points)?  polygon,TResult Function(@Vector2Converter()  Vector2 point1, @Vector2Converter()  Vector2 point2)?  segment,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DebugWorldShapeCapsule() when capsule != null:
return capsule(_that.center1,_that.center2,_that.radius);case _DebugWorldShapeCircle() when circle != null:
return circle(_that.radius,_that.center);case _DebugWorldShapePolygon() when polygon != null:
return polygon(_that.radius,_that.rotation,_that.halfHeight,_that.halfWidth,_that.center,_that.points);case _DebugWorldShapeSegment() when segment != null:
return segment(_that.point1,_that.point2);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function(@Vector2Converter()  Vector2 center1, @Vector2Converter()  Vector2 center2,  double radius)  capsule,required TResult Function( double radius, @Vector2Converter()  Vector2 center)  circle,required TResult Function( double radius,  double? rotation,  double? halfHeight,  double? halfWidth, @Vector2Converter()  Vector2? center, @Vector2Converter()  List<Vector2>? points)  polygon,required TResult Function(@Vector2Converter()  Vector2 point1, @Vector2Converter()  Vector2 point2)  segment,}) {final _that = this;
switch (_that) {
case _DebugWorldShapeCapsule():
return capsule(_that.center1,_that.center2,_that.radius);case _DebugWorldShapeCircle():
return circle(_that.radius,_that.center);case _DebugWorldShapePolygon():
return polygon(_that.radius,_that.rotation,_that.halfHeight,_that.halfWidth,_that.center,_that.points);case _DebugWorldShapeSegment():
return segment(_that.point1,_that.point2);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function(@Vector2Converter()  Vector2 center1, @Vector2Converter()  Vector2 center2,  double radius)?  capsule,TResult? Function( double radius, @Vector2Converter()  Vector2 center)?  circle,TResult? Function( double radius,  double? rotation,  double? halfHeight,  double? halfWidth, @Vector2Converter()  Vector2? center, @Vector2Converter()  List<Vector2>? points)?  polygon,TResult? Function(@Vector2Converter()  Vector2 point1, @Vector2Converter()  Vector2 point2)?  segment,}) {final _that = this;
switch (_that) {
case _DebugWorldShapeCapsule() when capsule != null:
return capsule(_that.center1,_that.center2,_that.radius);case _DebugWorldShapeCircle() when circle != null:
return circle(_that.radius,_that.center);case _DebugWorldShapePolygon() when polygon != null:
return polygon(_that.radius,_that.rotation,_that.halfHeight,_that.halfWidth,_that.center,_that.points);case _DebugWorldShapeSegment() when segment != null:
return segment(_that.point1,_that.point2);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DebugWorldShapeCapsule implements DebugGeometry, DebugGeometryCapsule {
  const _DebugWorldShapeCapsule({@Vector2Converter() required this.center1, @Vector2Converter() required this.center2, required this.radius,  String? $type}): $type = $type ?? 'capsule';
  factory _DebugWorldShapeCapsule.fromJson(Map<String, dynamic> json) => _$DebugWorldShapeCapsuleFromJson(json);

@Vector2Converter() final  Vector2 center1;
@Vector2Converter() final  Vector2 center2;
 final  double radius;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of DebugGeometry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebugWorldShapeCapsuleCopyWith<_DebugWorldShapeCapsule> get copyWith => __$DebugWorldShapeCapsuleCopyWithImpl<_DebugWorldShapeCapsule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DebugWorldShapeCapsuleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebugWorldShapeCapsule&&(identical(other.center1, center1) || other.center1 == center1)&&(identical(other.center2, center2) || other.center2 == center2)&&(identical(other.radius, radius) || other.radius == radius));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,center1,center2,radius);
}

@override
String toString() {
    return 'DebugGeometry.capsule(center1: $center1, center2: $center2, radius: $radius)';
}


}

/// @nodoc
abstract mixin class _$DebugWorldShapeCapsuleCopyWith<$Res> implements $DebugGeometryCopyWith<$Res> {
  factory _$DebugWorldShapeCapsuleCopyWith(_DebugWorldShapeCapsule value, $Res Function(_DebugWorldShapeCapsule) _then) = __$DebugWorldShapeCapsuleCopyWithImpl;
@useResult
$Res call({
@Vector2Converter() Vector2 center1,@Vector2Converter() Vector2 center2, double radius
});




}
/// @nodoc
class __$DebugWorldShapeCapsuleCopyWithImpl<$Res>
    implements _$DebugWorldShapeCapsuleCopyWith<$Res> {
  __$DebugWorldShapeCapsuleCopyWithImpl(this._self, this._then);

  final _DebugWorldShapeCapsule _self;
  final $Res Function(_DebugWorldShapeCapsule) _then;

/// Create a copy of DebugGeometry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? center1 = null,Object? center2 = null,Object? radius = null,}) {
  return _then(_DebugWorldShapeCapsule(
center1: null == center1 ? _self.center1 : center1 // ignore: cast_nullable_to_non_nullable
as Vector2,center2: null == center2 ? _self.center2 : center2 // ignore: cast_nullable_to_non_nullable
as Vector2,radius: null == radius ? _self.radius : radius // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
@JsonSerializable()

class _DebugWorldShapeCircle implements DebugGeometry, DebugGeometryCircle {
  const _DebugWorldShapeCircle({required this.radius, @Vector2Converter() required this.center,  String? $type}): $type = $type ?? 'circle';
  factory _DebugWorldShapeCircle.fromJson(Map<String, dynamic> json) => _$DebugWorldShapeCircleFromJson(json);

 final  double radius;
@Vector2Converter() final  Vector2 center;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of DebugGeometry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebugWorldShapeCircleCopyWith<_DebugWorldShapeCircle> get copyWith => __$DebugWorldShapeCircleCopyWithImpl<_DebugWorldShapeCircle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DebugWorldShapeCircleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebugWorldShapeCircle&&(identical(other.radius, radius) || other.radius == radius)&&(identical(other.center, center) || other.center == center));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,radius,center);
}

@override
String toString() {
    return 'DebugGeometry.circle(radius: $radius, center: $center)';
}


}

/// @nodoc
abstract mixin class _$DebugWorldShapeCircleCopyWith<$Res> implements $DebugGeometryCopyWith<$Res> {
  factory _$DebugWorldShapeCircleCopyWith(_DebugWorldShapeCircle value, $Res Function(_DebugWorldShapeCircle) _then) = __$DebugWorldShapeCircleCopyWithImpl;
@useResult
$Res call({
 double radius,@Vector2Converter() Vector2 center
});




}
/// @nodoc
class __$DebugWorldShapeCircleCopyWithImpl<$Res>
    implements _$DebugWorldShapeCircleCopyWith<$Res> {
  __$DebugWorldShapeCircleCopyWithImpl(this._self, this._then);

  final _DebugWorldShapeCircle _self;
  final $Res Function(_DebugWorldShapeCircle) _then;

/// Create a copy of DebugGeometry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? radius = null,Object? center = null,}) {
  return _then(_DebugWorldShapeCircle(
radius: null == radius ? _self.radius : radius // ignore: cast_nullable_to_non_nullable
as double,center: null == center ? _self.center : center // ignore: cast_nullable_to_non_nullable
as Vector2,
  ));
}


}

/// @nodoc
@JsonSerializable()

class _DebugWorldShapePolygon implements DebugGeometry, DebugGeometryPolygon {
  const _DebugWorldShapePolygon({required this.radius, this.rotation, this.halfHeight, this.halfWidth, @Vector2Converter() this.center, @Vector2Converter()  List<Vector2>? points,  String? $type}): _points = points,$type = $type ?? 'polygon';
  factory _DebugWorldShapePolygon.fromJson(Map<String, dynamic> json) => _$DebugWorldShapePolygonFromJson(json);

 final  double radius;
 final  double? rotation;
 final  double? halfHeight;
 final  double? halfWidth;
@Vector2Converter() final  Vector2? center;
 final  List<Vector2>? _points;
@Vector2Converter() List<Vector2>? get points {
  final value = _points;
  if (value == null) return null;
  if (_points is EqualUnmodifiableListView) return _points;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of DebugGeometry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebugWorldShapePolygonCopyWith<_DebugWorldShapePolygon> get copyWith => __$DebugWorldShapePolygonCopyWithImpl<_DebugWorldShapePolygon>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DebugWorldShapePolygonToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebugWorldShapePolygon&&(identical(other.radius, radius) || other.radius == radius)&&(identical(other.rotation, rotation) || other.rotation == rotation)&&(identical(other.halfHeight, halfHeight) || other.halfHeight == halfHeight)&&(identical(other.halfWidth, halfWidth) || other.halfWidth == halfWidth)&&(identical(other.center, center) || other.center == center)&&const DeepCollectionEquality().equals(other.points, _points));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,radius,rotation,halfHeight,halfWidth,center,const DeepCollectionEquality().hash(_points));
}

@override
String toString() {
    return 'DebugGeometry.polygon(radius: $radius, rotation: $rotation, halfHeight: $halfHeight, halfWidth: $halfWidth, center: $center, points: $points)';
}


}

/// @nodoc
abstract mixin class _$DebugWorldShapePolygonCopyWith<$Res> implements $DebugGeometryCopyWith<$Res> {
  factory _$DebugWorldShapePolygonCopyWith(_DebugWorldShapePolygon value, $Res Function(_DebugWorldShapePolygon) _then) = __$DebugWorldShapePolygonCopyWithImpl;
@useResult
$Res call({
 double radius, double? rotation, double? halfHeight, double? halfWidth,@Vector2Converter() Vector2? center,@Vector2Converter() List<Vector2>? points
});




}
/// @nodoc
class __$DebugWorldShapePolygonCopyWithImpl<$Res>
    implements _$DebugWorldShapePolygonCopyWith<$Res> {
  __$DebugWorldShapePolygonCopyWithImpl(this._self, this._then);

  final _DebugWorldShapePolygon _self;
  final $Res Function(_DebugWorldShapePolygon) _then;

/// Create a copy of DebugGeometry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? radius = null,Object? rotation = freezed,Object? halfHeight = freezed,Object? halfWidth = freezed,Object? center = freezed,Object? points = freezed,}) {
  return _then(_DebugWorldShapePolygon(
radius: null == radius ? _self.radius : radius // ignore: cast_nullable_to_non_nullable
as double,rotation: freezed == rotation ? _self.rotation : rotation // ignore: cast_nullable_to_non_nullable
as double?,halfHeight: freezed == halfHeight ? _self.halfHeight : halfHeight // ignore: cast_nullable_to_non_nullable
as double?,halfWidth: freezed == halfWidth ? _self.halfWidth : halfWidth // ignore: cast_nullable_to_non_nullable
as double?,center: freezed == center ? _self.center : center // ignore: cast_nullable_to_non_nullable
as Vector2?,points: freezed == points ? _self._points : points // ignore: cast_nullable_to_non_nullable
as List<Vector2>?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class _DebugWorldShapeSegment implements DebugGeometry {
  const _DebugWorldShapeSegment({@Vector2Converter() required this.point1, @Vector2Converter() required this.point2,  String? $type}): $type = $type ?? 'segment';
  factory _DebugWorldShapeSegment.fromJson(Map<String, dynamic> json) => _$DebugWorldShapeSegmentFromJson(json);

@Vector2Converter() final  Vector2 point1;
@Vector2Converter() final  Vector2 point2;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of DebugGeometry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebugWorldShapeSegmentCopyWith<_DebugWorldShapeSegment> get copyWith => __$DebugWorldShapeSegmentCopyWithImpl<_DebugWorldShapeSegment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DebugWorldShapeSegmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebugWorldShapeSegment&&(identical(other.point1, point1) || other.point1 == point1)&&(identical(other.point2, point2) || other.point2 == point2));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,point1,point2);
}

@override
String toString() {
    return 'DebugGeometry.segment(point1: $point1, point2: $point2)';
}


}

/// @nodoc
abstract mixin class _$DebugWorldShapeSegmentCopyWith<$Res> implements $DebugGeometryCopyWith<$Res> {
  factory _$DebugWorldShapeSegmentCopyWith(_DebugWorldShapeSegment value, $Res Function(_DebugWorldShapeSegment) _then) = __$DebugWorldShapeSegmentCopyWithImpl;
@useResult
$Res call({
@Vector2Converter() Vector2 point1,@Vector2Converter() Vector2 point2
});




}
/// @nodoc
class __$DebugWorldShapeSegmentCopyWithImpl<$Res>
    implements _$DebugWorldShapeSegmentCopyWith<$Res> {
  __$DebugWorldShapeSegmentCopyWithImpl(this._self, this._then);

  final _DebugWorldShapeSegment _self;
  final $Res Function(_DebugWorldShapeSegment) _then;

/// Create a copy of DebugGeometry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? point1 = null,Object? point2 = null,}) {
  return _then(_DebugWorldShapeSegment(
point1: null == point1 ? _self.point1 : point1 // ignore: cast_nullable_to_non_nullable
as Vector2,point2: null == point2 ? _self.point2 : point2 // ignore: cast_nullable_to_non_nullable
as Vector2,
  ));
}


}

// dart format on
