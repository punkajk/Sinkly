// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'metrics.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MetricItemImpl _$$MetricItemImplFromJson(Map<String, dynamic> json) =>
    _$MetricItemImpl(
      name: json['name'] as String,
      count: (json['count'] as num).toInt(),
      color: json['color'] as String?,
      percent: (json['percent'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$MetricItemImplToJson(_$MetricItemImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'count': instance.count,
      'color': instance.color,
      'percent': instance.percent,
    };

_$ViewDataPointImpl _$$ViewDataPointImplFromJson(Map<String, dynamic> json) =>
    _$ViewDataPointImpl(
      time: json['time'] as String,
      visitors: (json['visitors'] as num).toInt(),
      visits: (json['visits'] as num).toInt(),
    );

Map<String, dynamic> _$$ViewDataPointImplToJson(_$ViewDataPointImpl instance) =>
    <String, dynamic>{
      'time': instance.time,
      'visitors': instance.visitors,
      'visits': instance.visits,
    };

_$CounterDataImpl _$$CounterDataImplFromJson(Map<String, dynamic> json) =>
    _$CounterDataImpl(
      visits: (json['visits'] as num?)?.toInt() ?? 0,
      visitors: (json['visitors'] as num?)?.toInt() ?? 0,
      referers: (json['referers'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$CounterDataImplToJson(_$CounterDataImpl instance) =>
    <String, dynamic>{
      'visits': instance.visits,
      'visitors': instance.visitors,
      'referers': instance.referers,
    };

_$LocationDataImpl _$$LocationDataImplFromJson(Map<String, dynamic> json) =>
    _$LocationDataImpl(
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$$LocationDataImplToJson(_$LocationDataImpl instance) =>
    <String, dynamic>{
      'lat': instance.lat,
      'lng': instance.lng,
      'count': instance.count,
    };

_$DateRangeImpl _$$DateRangeImplFromJson(Map<String, dynamic> json) =>
    _$DateRangeImpl(
      startAt: (json['startAt'] as num).toInt(),
      endAt: (json['endAt'] as num).toInt(),
    );

Map<String, dynamic> _$$DateRangeImplToJson(_$DateRangeImpl instance) =>
    <String, dynamic>{'startAt': instance.startAt, 'endAt': instance.endAt};

_$AreaDataImpl _$$AreaDataImplFromJson(Map<String, dynamic> json) =>
    _$AreaDataImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$$AreaDataImplToJson(_$AreaDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'count': instance.count,
    };

_$AnalyticsOverviewImpl _$$AnalyticsOverviewImplFromJson(
  Map<String, dynamic> json,
) => _$AnalyticsOverviewImpl(
  counters: CounterData.fromJson(json['counters'] as Map<String, dynamic>),
  views:
      (json['views'] as List<dynamic>)
          .map((e) => ViewDataPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
  countries:
      (json['countries'] as List<dynamic>)
          .map((e) => MetricItem.fromJson(e as Map<String, dynamic>))
          .toList(),
  cities:
      (json['cities'] as List<dynamic>)
          .map((e) => MetricItem.fromJson(e as Map<String, dynamic>))
          .toList(),
  referrers:
      (json['referrers'] as List<dynamic>)
          .map((e) => MetricItem.fromJson(e as Map<String, dynamic>))
          .toList(),
  browsers:
      (json['browsers'] as List<dynamic>)
          .map((e) => MetricItem.fromJson(e as Map<String, dynamic>))
          .toList(),
  os:
      (json['os'] as List<dynamic>)
          .map((e) => MetricItem.fromJson(e as Map<String, dynamic>))
          .toList(),
  devices:
      (json['devices'] as List<dynamic>)
          .map((e) => MetricItem.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$$AnalyticsOverviewImplToJson(
  _$AnalyticsOverviewImpl instance,
) => <String, dynamic>{
  'counters': instance.counters,
  'views': instance.views,
  'countries': instance.countries,
  'cities': instance.cities,
  'referrers': instance.referrers,
  'browsers': instance.browsers,
  'os': instance.os,
  'devices': instance.devices,
};
