// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'metrics.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MetricItem _$MetricItemFromJson(Map<String, dynamic> json) {
  return _MetricItem.fromJson(json);
}

/// @nodoc
mixin _$MetricItem {
  String get name => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;
  double? get percent => throw _privateConstructorUsedError;

  /// Serializes this MetricItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MetricItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MetricItemCopyWith<MetricItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MetricItemCopyWith<$Res> {
  factory $MetricItemCopyWith(
    MetricItem value,
    $Res Function(MetricItem) then,
  ) = _$MetricItemCopyWithImpl<$Res, MetricItem>;
  @useResult
  $Res call({String name, int count, String? color, double? percent});
}

/// @nodoc
class _$MetricItemCopyWithImpl<$Res, $Val extends MetricItem>
    implements $MetricItemCopyWith<$Res> {
  _$MetricItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MetricItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? count = null,
    Object? color = freezed,
    Object? percent = freezed,
  }) {
    return _then(
      _value.copyWith(
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
            count:
                null == count
                    ? _value.count
                    : count // ignore: cast_nullable_to_non_nullable
                        as int,
            color:
                freezed == color
                    ? _value.color
                    : color // ignore: cast_nullable_to_non_nullable
                        as String?,
            percent:
                freezed == percent
                    ? _value.percent
                    : percent // ignore: cast_nullable_to_non_nullable
                        as double?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MetricItemImplCopyWith<$Res>
    implements $MetricItemCopyWith<$Res> {
  factory _$$MetricItemImplCopyWith(
    _$MetricItemImpl value,
    $Res Function(_$MetricItemImpl) then,
  ) = __$$MetricItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, int count, String? color, double? percent});
}

/// @nodoc
class __$$MetricItemImplCopyWithImpl<$Res>
    extends _$MetricItemCopyWithImpl<$Res, _$MetricItemImpl>
    implements _$$MetricItemImplCopyWith<$Res> {
  __$$MetricItemImplCopyWithImpl(
    _$MetricItemImpl _value,
    $Res Function(_$MetricItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MetricItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? count = null,
    Object? color = freezed,
    Object? percent = freezed,
  }) {
    return _then(
      _$MetricItemImpl(
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
        count:
            null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                    as int,
        color:
            freezed == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                    as String?,
        percent:
            freezed == percent
                ? _value.percent
                : percent // ignore: cast_nullable_to_non_nullable
                    as double?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MetricItemImpl implements _MetricItem {
  const _$MetricItemImpl({
    required this.name,
    required this.count,
    this.color,
    this.percent,
  });

  factory _$MetricItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$MetricItemImplFromJson(json);

  @override
  final String name;
  @override
  final int count;
  @override
  final String? color;
  @override
  final double? percent;

  @override
  String toString() {
    return 'MetricItem(name: $name, count: $count, color: $color, percent: $percent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MetricItemImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.percent, percent) || other.percent == percent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, count, color, percent);

  /// Create a copy of MetricItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MetricItemImplCopyWith<_$MetricItemImpl> get copyWith =>
      __$$MetricItemImplCopyWithImpl<_$MetricItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MetricItemImplToJson(this);
  }
}

abstract class _MetricItem implements MetricItem {
  const factory _MetricItem({
    required final String name,
    required final int count,
    final String? color,
    final double? percent,
  }) = _$MetricItemImpl;

  factory _MetricItem.fromJson(Map<String, dynamic> json) =
      _$MetricItemImpl.fromJson;

  @override
  String get name;
  @override
  int get count;
  @override
  String? get color;
  @override
  double? get percent;

  /// Create a copy of MetricItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MetricItemImplCopyWith<_$MetricItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ViewDataPoint _$ViewDataPointFromJson(Map<String, dynamic> json) {
  return _ViewDataPoint.fromJson(json);
}

/// @nodoc
mixin _$ViewDataPoint {
  String get time => throw _privateConstructorUsedError;
  int get visitors => throw _privateConstructorUsedError;
  int get visits => throw _privateConstructorUsedError;

  /// Serializes this ViewDataPoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ViewDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ViewDataPointCopyWith<ViewDataPoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ViewDataPointCopyWith<$Res> {
  factory $ViewDataPointCopyWith(
    ViewDataPoint value,
    $Res Function(ViewDataPoint) then,
  ) = _$ViewDataPointCopyWithImpl<$Res, ViewDataPoint>;
  @useResult
  $Res call({String time, int visitors, int visits});
}

/// @nodoc
class _$ViewDataPointCopyWithImpl<$Res, $Val extends ViewDataPoint>
    implements $ViewDataPointCopyWith<$Res> {
  _$ViewDataPointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ViewDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? time = null,
    Object? visitors = null,
    Object? visits = null,
  }) {
    return _then(
      _value.copyWith(
            time:
                null == time
                    ? _value.time
                    : time // ignore: cast_nullable_to_non_nullable
                        as String,
            visitors:
                null == visitors
                    ? _value.visitors
                    : visitors // ignore: cast_nullable_to_non_nullable
                        as int,
            visits:
                null == visits
                    ? _value.visits
                    : visits // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ViewDataPointImplCopyWith<$Res>
    implements $ViewDataPointCopyWith<$Res> {
  factory _$$ViewDataPointImplCopyWith(
    _$ViewDataPointImpl value,
    $Res Function(_$ViewDataPointImpl) then,
  ) = __$$ViewDataPointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String time, int visitors, int visits});
}

/// @nodoc
class __$$ViewDataPointImplCopyWithImpl<$Res>
    extends _$ViewDataPointCopyWithImpl<$Res, _$ViewDataPointImpl>
    implements _$$ViewDataPointImplCopyWith<$Res> {
  __$$ViewDataPointImplCopyWithImpl(
    _$ViewDataPointImpl _value,
    $Res Function(_$ViewDataPointImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ViewDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? time = null,
    Object? visitors = null,
    Object? visits = null,
  }) {
    return _then(
      _$ViewDataPointImpl(
        time:
            null == time
                ? _value.time
                : time // ignore: cast_nullable_to_non_nullable
                    as String,
        visitors:
            null == visitors
                ? _value.visitors
                : visitors // ignore: cast_nullable_to_non_nullable
                    as int,
        visits:
            null == visits
                ? _value.visits
                : visits // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ViewDataPointImpl implements _ViewDataPoint {
  const _$ViewDataPointImpl({
    required this.time,
    required this.visitors,
    required this.visits,
  });

  factory _$ViewDataPointImpl.fromJson(Map<String, dynamic> json) =>
      _$$ViewDataPointImplFromJson(json);

  @override
  final String time;
  @override
  final int visitors;
  @override
  final int visits;

  @override
  String toString() {
    return 'ViewDataPoint(time: $time, visitors: $visitors, visits: $visits)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ViewDataPointImpl &&
            (identical(other.time, time) || other.time == time) &&
            (identical(other.visitors, visitors) ||
                other.visitors == visitors) &&
            (identical(other.visits, visits) || other.visits == visits));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, time, visitors, visits);

  /// Create a copy of ViewDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ViewDataPointImplCopyWith<_$ViewDataPointImpl> get copyWith =>
      __$$ViewDataPointImplCopyWithImpl<_$ViewDataPointImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ViewDataPointImplToJson(this);
  }
}

abstract class _ViewDataPoint implements ViewDataPoint {
  const factory _ViewDataPoint({
    required final String time,
    required final int visitors,
    required final int visits,
  }) = _$ViewDataPointImpl;

  factory _ViewDataPoint.fromJson(Map<String, dynamic> json) =
      _$ViewDataPointImpl.fromJson;

  @override
  String get time;
  @override
  int get visitors;
  @override
  int get visits;

  /// Create a copy of ViewDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ViewDataPointImplCopyWith<_$ViewDataPointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CounterData _$CounterDataFromJson(Map<String, dynamic> json) {
  return _CounterData.fromJson(json);
}

/// @nodoc
mixin _$CounterData {
  int get visits => throw _privateConstructorUsedError;
  int get visitors => throw _privateConstructorUsedError;
  int get referers => throw _privateConstructorUsedError;

  /// Serializes this CounterData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CounterData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CounterDataCopyWith<CounterData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CounterDataCopyWith<$Res> {
  factory $CounterDataCopyWith(
    CounterData value,
    $Res Function(CounterData) then,
  ) = _$CounterDataCopyWithImpl<$Res, CounterData>;
  @useResult
  $Res call({int visits, int visitors, int referers});
}

/// @nodoc
class _$CounterDataCopyWithImpl<$Res, $Val extends CounterData>
    implements $CounterDataCopyWith<$Res> {
  _$CounterDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CounterData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? visits = null,
    Object? visitors = null,
    Object? referers = null,
  }) {
    return _then(
      _value.copyWith(
            visits:
                null == visits
                    ? _value.visits
                    : visits // ignore: cast_nullable_to_non_nullable
                        as int,
            visitors:
                null == visitors
                    ? _value.visitors
                    : visitors // ignore: cast_nullable_to_non_nullable
                        as int,
            referers:
                null == referers
                    ? _value.referers
                    : referers // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CounterDataImplCopyWith<$Res>
    implements $CounterDataCopyWith<$Res> {
  factory _$$CounterDataImplCopyWith(
    _$CounterDataImpl value,
    $Res Function(_$CounterDataImpl) then,
  ) = __$$CounterDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int visits, int visitors, int referers});
}

/// @nodoc
class __$$CounterDataImplCopyWithImpl<$Res>
    extends _$CounterDataCopyWithImpl<$Res, _$CounterDataImpl>
    implements _$$CounterDataImplCopyWith<$Res> {
  __$$CounterDataImplCopyWithImpl(
    _$CounterDataImpl _value,
    $Res Function(_$CounterDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CounterData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? visits = null,
    Object? visitors = null,
    Object? referers = null,
  }) {
    return _then(
      _$CounterDataImpl(
        visits:
            null == visits
                ? _value.visits
                : visits // ignore: cast_nullable_to_non_nullable
                    as int,
        visitors:
            null == visitors
                ? _value.visitors
                : visitors // ignore: cast_nullable_to_non_nullable
                    as int,
        referers:
            null == referers
                ? _value.referers
                : referers // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CounterDataImpl implements _CounterData {
  const _$CounterDataImpl({
    this.visits = 0,
    this.visitors = 0,
    this.referers = 0,
  });

  factory _$CounterDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$CounterDataImplFromJson(json);

  @override
  @JsonKey()
  final int visits;
  @override
  @JsonKey()
  final int visitors;
  @override
  @JsonKey()
  final int referers;

  @override
  String toString() {
    return 'CounterData(visits: $visits, visitors: $visitors, referers: $referers)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CounterDataImpl &&
            (identical(other.visits, visits) || other.visits == visits) &&
            (identical(other.visitors, visitors) ||
                other.visitors == visitors) &&
            (identical(other.referers, referers) ||
                other.referers == referers));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, visits, visitors, referers);

  /// Create a copy of CounterData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CounterDataImplCopyWith<_$CounterDataImpl> get copyWith =>
      __$$CounterDataImplCopyWithImpl<_$CounterDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CounterDataImplToJson(this);
  }
}

abstract class _CounterData implements CounterData {
  const factory _CounterData({
    final int visits,
    final int visitors,
    final int referers,
  }) = _$CounterDataImpl;

  factory _CounterData.fromJson(Map<String, dynamic> json) =
      _$CounterDataImpl.fromJson;

  @override
  int get visits;
  @override
  int get visitors;
  @override
  int get referers;

  /// Create a copy of CounterData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CounterDataImplCopyWith<_$CounterDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LocationData _$LocationDataFromJson(Map<String, dynamic> json) {
  return _LocationData.fromJson(json);
}

/// @nodoc
mixin _$LocationData {
  double get lat => throw _privateConstructorUsedError;
  double get lng => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;

  /// Serializes this LocationData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocationData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationDataCopyWith<LocationData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationDataCopyWith<$Res> {
  factory $LocationDataCopyWith(
    LocationData value,
    $Res Function(LocationData) then,
  ) = _$LocationDataCopyWithImpl<$Res, LocationData>;
  @useResult
  $Res call({double lat, double lng, int count});
}

/// @nodoc
class _$LocationDataCopyWithImpl<$Res, $Val extends LocationData>
    implements $LocationDataCopyWith<$Res> {
  _$LocationDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocationData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? lat = null, Object? lng = null, Object? count = null}) {
    return _then(
      _value.copyWith(
            lat:
                null == lat
                    ? _value.lat
                    : lat // ignore: cast_nullable_to_non_nullable
                        as double,
            lng:
                null == lng
                    ? _value.lng
                    : lng // ignore: cast_nullable_to_non_nullable
                        as double,
            count:
                null == count
                    ? _value.count
                    : count // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LocationDataImplCopyWith<$Res>
    implements $LocationDataCopyWith<$Res> {
  factory _$$LocationDataImplCopyWith(
    _$LocationDataImpl value,
    $Res Function(_$LocationDataImpl) then,
  ) = __$$LocationDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double lat, double lng, int count});
}

/// @nodoc
class __$$LocationDataImplCopyWithImpl<$Res>
    extends _$LocationDataCopyWithImpl<$Res, _$LocationDataImpl>
    implements _$$LocationDataImplCopyWith<$Res> {
  __$$LocationDataImplCopyWithImpl(
    _$LocationDataImpl _value,
    $Res Function(_$LocationDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LocationData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? lat = null, Object? lng = null, Object? count = null}) {
    return _then(
      _$LocationDataImpl(
        lat:
            null == lat
                ? _value.lat
                : lat // ignore: cast_nullable_to_non_nullable
                    as double,
        lng:
            null == lng
                ? _value.lng
                : lng // ignore: cast_nullable_to_non_nullable
                    as double,
        count:
            null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationDataImpl implements _LocationData {
  const _$LocationDataImpl({
    required this.lat,
    required this.lng,
    required this.count,
  });

  factory _$LocationDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationDataImplFromJson(json);

  @override
  final double lat;
  @override
  final double lng;
  @override
  final int count;

  @override
  String toString() {
    return 'LocationData(lat: $lat, lng: $lng, count: $count)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationDataImpl &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng) &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, lat, lng, count);

  /// Create a copy of LocationData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationDataImplCopyWith<_$LocationDataImpl> get copyWith =>
      __$$LocationDataImplCopyWithImpl<_$LocationDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationDataImplToJson(this);
  }
}

abstract class _LocationData implements LocationData {
  const factory _LocationData({
    required final double lat,
    required final double lng,
    required final int count,
  }) = _$LocationDataImpl;

  factory _LocationData.fromJson(Map<String, dynamic> json) =
      _$LocationDataImpl.fromJson;

  @override
  double get lat;
  @override
  double get lng;
  @override
  int get count;

  /// Create a copy of LocationData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationDataImplCopyWith<_$LocationDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DateRange _$DateRangeFromJson(Map<String, dynamic> json) {
  return _DateRange.fromJson(json);
}

/// @nodoc
mixin _$DateRange {
  int get startAt => throw _privateConstructorUsedError;
  int get endAt => throw _privateConstructorUsedError;

  /// Serializes this DateRange to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DateRange
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DateRangeCopyWith<DateRange> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DateRangeCopyWith<$Res> {
  factory $DateRangeCopyWith(DateRange value, $Res Function(DateRange) then) =
      _$DateRangeCopyWithImpl<$Res, DateRange>;
  @useResult
  $Res call({int startAt, int endAt});
}

/// @nodoc
class _$DateRangeCopyWithImpl<$Res, $Val extends DateRange>
    implements $DateRangeCopyWith<$Res> {
  _$DateRangeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DateRange
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? startAt = null, Object? endAt = null}) {
    return _then(
      _value.copyWith(
            startAt:
                null == startAt
                    ? _value.startAt
                    : startAt // ignore: cast_nullable_to_non_nullable
                        as int,
            endAt:
                null == endAt
                    ? _value.endAt
                    : endAt // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DateRangeImplCopyWith<$Res>
    implements $DateRangeCopyWith<$Res> {
  factory _$$DateRangeImplCopyWith(
    _$DateRangeImpl value,
    $Res Function(_$DateRangeImpl) then,
  ) = __$$DateRangeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int startAt, int endAt});
}

/// @nodoc
class __$$DateRangeImplCopyWithImpl<$Res>
    extends _$DateRangeCopyWithImpl<$Res, _$DateRangeImpl>
    implements _$$DateRangeImplCopyWith<$Res> {
  __$$DateRangeImplCopyWithImpl(
    _$DateRangeImpl _value,
    $Res Function(_$DateRangeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DateRange
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? startAt = null, Object? endAt = null}) {
    return _then(
      _$DateRangeImpl(
        startAt:
            null == startAt
                ? _value.startAt
                : startAt // ignore: cast_nullable_to_non_nullable
                    as int,
        endAt:
            null == endAt
                ? _value.endAt
                : endAt // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DateRangeImpl implements _DateRange {
  const _$DateRangeImpl({required this.startAt, required this.endAt});

  factory _$DateRangeImpl.fromJson(Map<String, dynamic> json) =>
      _$$DateRangeImplFromJson(json);

  @override
  final int startAt;
  @override
  final int endAt;

  @override
  String toString() {
    return 'DateRange(startAt: $startAt, endAt: $endAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DateRangeImpl &&
            (identical(other.startAt, startAt) || other.startAt == startAt) &&
            (identical(other.endAt, endAt) || other.endAt == endAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, startAt, endAt);

  /// Create a copy of DateRange
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DateRangeImplCopyWith<_$DateRangeImpl> get copyWith =>
      __$$DateRangeImplCopyWithImpl<_$DateRangeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DateRangeImplToJson(this);
  }
}

abstract class _DateRange implements DateRange {
  const factory _DateRange({
    required final int startAt,
    required final int endAt,
  }) = _$DateRangeImpl;

  factory _DateRange.fromJson(Map<String, dynamic> json) =
      _$DateRangeImpl.fromJson;

  @override
  int get startAt;
  @override
  int get endAt;

  /// Create a copy of DateRange
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DateRangeImplCopyWith<_$DateRangeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AreaData _$AreaDataFromJson(Map<String, dynamic> json) {
  return _AreaData.fromJson(json);
}

/// @nodoc
mixin _$AreaData {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;

  /// Serializes this AreaData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AreaData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AreaDataCopyWith<AreaData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AreaDataCopyWith<$Res> {
  factory $AreaDataCopyWith(AreaData value, $Res Function(AreaData) then) =
      _$AreaDataCopyWithImpl<$Res, AreaData>;
  @useResult
  $Res call({String id, String name, int count});
}

/// @nodoc
class _$AreaDataCopyWithImpl<$Res, $Val extends AreaData>
    implements $AreaDataCopyWith<$Res> {
  _$AreaDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AreaData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null, Object? count = null}) {
    return _then(
      _value.copyWith(
            id:
                null == id
                    ? _value.id
                    : id // ignore: cast_nullable_to_non_nullable
                        as String,
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
            count:
                null == count
                    ? _value.count
                    : count // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AreaDataImplCopyWith<$Res>
    implements $AreaDataCopyWith<$Res> {
  factory _$$AreaDataImplCopyWith(
    _$AreaDataImpl value,
    $Res Function(_$AreaDataImpl) then,
  ) = __$$AreaDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, int count});
}

/// @nodoc
class __$$AreaDataImplCopyWithImpl<$Res>
    extends _$AreaDataCopyWithImpl<$Res, _$AreaDataImpl>
    implements _$$AreaDataImplCopyWith<$Res> {
  __$$AreaDataImplCopyWithImpl(
    _$AreaDataImpl _value,
    $Res Function(_$AreaDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AreaData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null, Object? count = null}) {
    return _then(
      _$AreaDataImpl(
        id:
            null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                    as String,
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
        count:
            null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AreaDataImpl implements _AreaData {
  const _$AreaDataImpl({
    required this.id,
    required this.name,
    required this.count,
  });

  factory _$AreaDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$AreaDataImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final int count;

  @override
  String toString() {
    return 'AreaData(id: $id, name: $name, count: $count)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AreaDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, count);

  /// Create a copy of AreaData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AreaDataImplCopyWith<_$AreaDataImpl> get copyWith =>
      __$$AreaDataImplCopyWithImpl<_$AreaDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AreaDataImplToJson(this);
  }
}

abstract class _AreaData implements AreaData {
  const factory _AreaData({
    required final String id,
    required final String name,
    required final int count,
  }) = _$AreaDataImpl;

  factory _AreaData.fromJson(Map<String, dynamic> json) =
      _$AreaDataImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  int get count;

  /// Create a copy of AreaData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AreaDataImplCopyWith<_$AreaDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AnalyticsOverview _$AnalyticsOverviewFromJson(Map<String, dynamic> json) {
  return _AnalyticsOverview.fromJson(json);
}

/// @nodoc
mixin _$AnalyticsOverview {
  CounterData get counters => throw _privateConstructorUsedError;
  List<ViewDataPoint> get views => throw _privateConstructorUsedError;
  List<MetricItem> get countries => throw _privateConstructorUsedError;
  List<MetricItem> get cities => throw _privateConstructorUsedError;
  List<MetricItem> get referrers => throw _privateConstructorUsedError;
  List<MetricItem> get browsers => throw _privateConstructorUsedError;
  List<MetricItem> get os => throw _privateConstructorUsedError;
  List<MetricItem> get devices => throw _privateConstructorUsedError;

  /// Serializes this AnalyticsOverview to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnalyticsOverview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalyticsOverviewCopyWith<AnalyticsOverview> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalyticsOverviewCopyWith<$Res> {
  factory $AnalyticsOverviewCopyWith(
    AnalyticsOverview value,
    $Res Function(AnalyticsOverview) then,
  ) = _$AnalyticsOverviewCopyWithImpl<$Res, AnalyticsOverview>;
  @useResult
  $Res call({
    CounterData counters,
    List<ViewDataPoint> views,
    List<MetricItem> countries,
    List<MetricItem> cities,
    List<MetricItem> referrers,
    List<MetricItem> browsers,
    List<MetricItem> os,
    List<MetricItem> devices,
  });

  $CounterDataCopyWith<$Res> get counters;
}

/// @nodoc
class _$AnalyticsOverviewCopyWithImpl<$Res, $Val extends AnalyticsOverview>
    implements $AnalyticsOverviewCopyWith<$Res> {
  _$AnalyticsOverviewCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalyticsOverview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? counters = null,
    Object? views = null,
    Object? countries = null,
    Object? cities = null,
    Object? referrers = null,
    Object? browsers = null,
    Object? os = null,
    Object? devices = null,
  }) {
    return _then(
      _value.copyWith(
            counters:
                null == counters
                    ? _value.counters
                    : counters // ignore: cast_nullable_to_non_nullable
                        as CounterData,
            views:
                null == views
                    ? _value.views
                    : views // ignore: cast_nullable_to_non_nullable
                        as List<ViewDataPoint>,
            countries:
                null == countries
                    ? _value.countries
                    : countries // ignore: cast_nullable_to_non_nullable
                        as List<MetricItem>,
            cities:
                null == cities
                    ? _value.cities
                    : cities // ignore: cast_nullable_to_non_nullable
                        as List<MetricItem>,
            referrers:
                null == referrers
                    ? _value.referrers
                    : referrers // ignore: cast_nullable_to_non_nullable
                        as List<MetricItem>,
            browsers:
                null == browsers
                    ? _value.browsers
                    : browsers // ignore: cast_nullable_to_non_nullable
                        as List<MetricItem>,
            os:
                null == os
                    ? _value.os
                    : os // ignore: cast_nullable_to_non_nullable
                        as List<MetricItem>,
            devices:
                null == devices
                    ? _value.devices
                    : devices // ignore: cast_nullable_to_non_nullable
                        as List<MetricItem>,
          )
          as $Val,
    );
  }

  /// Create a copy of AnalyticsOverview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CounterDataCopyWith<$Res> get counters {
    return $CounterDataCopyWith<$Res>(_value.counters, (value) {
      return _then(_value.copyWith(counters: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AnalyticsOverviewImplCopyWith<$Res>
    implements $AnalyticsOverviewCopyWith<$Res> {
  factory _$$AnalyticsOverviewImplCopyWith(
    _$AnalyticsOverviewImpl value,
    $Res Function(_$AnalyticsOverviewImpl) then,
  ) = __$$AnalyticsOverviewImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    CounterData counters,
    List<ViewDataPoint> views,
    List<MetricItem> countries,
    List<MetricItem> cities,
    List<MetricItem> referrers,
    List<MetricItem> browsers,
    List<MetricItem> os,
    List<MetricItem> devices,
  });

  @override
  $CounterDataCopyWith<$Res> get counters;
}

/// @nodoc
class __$$AnalyticsOverviewImplCopyWithImpl<$Res>
    extends _$AnalyticsOverviewCopyWithImpl<$Res, _$AnalyticsOverviewImpl>
    implements _$$AnalyticsOverviewImplCopyWith<$Res> {
  __$$AnalyticsOverviewImplCopyWithImpl(
    _$AnalyticsOverviewImpl _value,
    $Res Function(_$AnalyticsOverviewImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AnalyticsOverview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? counters = null,
    Object? views = null,
    Object? countries = null,
    Object? cities = null,
    Object? referrers = null,
    Object? browsers = null,
    Object? os = null,
    Object? devices = null,
  }) {
    return _then(
      _$AnalyticsOverviewImpl(
        counters:
            null == counters
                ? _value.counters
                : counters // ignore: cast_nullable_to_non_nullable
                    as CounterData,
        views:
            null == views
                ? _value._views
                : views // ignore: cast_nullable_to_non_nullable
                    as List<ViewDataPoint>,
        countries:
            null == countries
                ? _value._countries
                : countries // ignore: cast_nullable_to_non_nullable
                    as List<MetricItem>,
        cities:
            null == cities
                ? _value._cities
                : cities // ignore: cast_nullable_to_non_nullable
                    as List<MetricItem>,
        referrers:
            null == referrers
                ? _value._referrers
                : referrers // ignore: cast_nullable_to_non_nullable
                    as List<MetricItem>,
        browsers:
            null == browsers
                ? _value._browsers
                : browsers // ignore: cast_nullable_to_non_nullable
                    as List<MetricItem>,
        os:
            null == os
                ? _value._os
                : os // ignore: cast_nullable_to_non_nullable
                    as List<MetricItem>,
        devices:
            null == devices
                ? _value._devices
                : devices // ignore: cast_nullable_to_non_nullable
                    as List<MetricItem>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AnalyticsOverviewImpl implements _AnalyticsOverview {
  const _$AnalyticsOverviewImpl({
    required this.counters,
    required final List<ViewDataPoint> views,
    required final List<MetricItem> countries,
    required final List<MetricItem> cities,
    required final List<MetricItem> referrers,
    required final List<MetricItem> browsers,
    required final List<MetricItem> os,
    required final List<MetricItem> devices,
  }) : _views = views,
       _countries = countries,
       _cities = cities,
       _referrers = referrers,
       _browsers = browsers,
       _os = os,
       _devices = devices;

  factory _$AnalyticsOverviewImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnalyticsOverviewImplFromJson(json);

  @override
  final CounterData counters;
  final List<ViewDataPoint> _views;
  @override
  List<ViewDataPoint> get views {
    if (_views is EqualUnmodifiableListView) return _views;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_views);
  }

  final List<MetricItem> _countries;
  @override
  List<MetricItem> get countries {
    if (_countries is EqualUnmodifiableListView) return _countries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_countries);
  }

  final List<MetricItem> _cities;
  @override
  List<MetricItem> get cities {
    if (_cities is EqualUnmodifiableListView) return _cities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cities);
  }

  final List<MetricItem> _referrers;
  @override
  List<MetricItem> get referrers {
    if (_referrers is EqualUnmodifiableListView) return _referrers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_referrers);
  }

  final List<MetricItem> _browsers;
  @override
  List<MetricItem> get browsers {
    if (_browsers is EqualUnmodifiableListView) return _browsers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_browsers);
  }

  final List<MetricItem> _os;
  @override
  List<MetricItem> get os {
    if (_os is EqualUnmodifiableListView) return _os;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_os);
  }

  final List<MetricItem> _devices;
  @override
  List<MetricItem> get devices {
    if (_devices is EqualUnmodifiableListView) return _devices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_devices);
  }

  @override
  String toString() {
    return 'AnalyticsOverview(counters: $counters, views: $views, countries: $countries, cities: $cities, referrers: $referrers, browsers: $browsers, os: $os, devices: $devices)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnalyticsOverviewImpl &&
            (identical(other.counters, counters) ||
                other.counters == counters) &&
            const DeepCollectionEquality().equals(other._views, _views) &&
            const DeepCollectionEquality().equals(
              other._countries,
              _countries,
            ) &&
            const DeepCollectionEquality().equals(other._cities, _cities) &&
            const DeepCollectionEquality().equals(
              other._referrers,
              _referrers,
            ) &&
            const DeepCollectionEquality().equals(other._browsers, _browsers) &&
            const DeepCollectionEquality().equals(other._os, _os) &&
            const DeepCollectionEquality().equals(other._devices, _devices));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    counters,
    const DeepCollectionEquality().hash(_views),
    const DeepCollectionEquality().hash(_countries),
    const DeepCollectionEquality().hash(_cities),
    const DeepCollectionEquality().hash(_referrers),
    const DeepCollectionEquality().hash(_browsers),
    const DeepCollectionEquality().hash(_os),
    const DeepCollectionEquality().hash(_devices),
  );

  /// Create a copy of AnalyticsOverview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalyticsOverviewImplCopyWith<_$AnalyticsOverviewImpl> get copyWith =>
      __$$AnalyticsOverviewImplCopyWithImpl<_$AnalyticsOverviewImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalyticsOverviewImplToJson(this);
  }
}

abstract class _AnalyticsOverview implements AnalyticsOverview {
  const factory _AnalyticsOverview({
    required final CounterData counters,
    required final List<ViewDataPoint> views,
    required final List<MetricItem> countries,
    required final List<MetricItem> cities,
    required final List<MetricItem> referrers,
    required final List<MetricItem> browsers,
    required final List<MetricItem> os,
    required final List<MetricItem> devices,
  }) = _$AnalyticsOverviewImpl;

  factory _AnalyticsOverview.fromJson(Map<String, dynamic> json) =
      _$AnalyticsOverviewImpl.fromJson;

  @override
  CounterData get counters;
  @override
  List<ViewDataPoint> get views;
  @override
  List<MetricItem> get countries;
  @override
  List<MetricItem> get cities;
  @override
  List<MetricItem> get referrers;
  @override
  List<MetricItem> get browsers;
  @override
  List<MetricItem> get os;
  @override
  List<MetricItem> get devices;

  /// Create a copy of AnalyticsOverview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalyticsOverviewImplCopyWith<_$AnalyticsOverviewImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
