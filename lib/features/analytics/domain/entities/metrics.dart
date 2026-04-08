import 'package:freezed_annotation/freezed_annotation.dart';

part 'metrics.freezed.dart';
part 'metrics.g.dart';

@freezed
class MetricItem with _$MetricItem {
  const factory MetricItem({
    required String name,
    required int count,
    String? color,
    double? percent,
  }) = _MetricItem;

  factory MetricItem.fromJson(Map<String, dynamic> json) =>
      _$MetricItemFromJson(json);
}

@freezed
class ViewDataPoint with _$ViewDataPoint {
  const factory ViewDataPoint({
    required String time,
    required int visitors,
    required int visits,
  }) = _ViewDataPoint;

  factory ViewDataPoint.fromJson(Map<String, dynamic> json) =>
      _$ViewDataPointFromJson(json);
}

@freezed
class CounterData with _$CounterData {
  const factory CounterData({
    @Default(0) int visits,
    @Default(0) int visitors,
    @Default(0) int referers,
  }) = _CounterData;

  factory CounterData.fromJson(Map<String, dynamic> json) =>
      _$CounterDataFromJson(json);
}

@freezed
class LocationData with _$LocationData {
  const factory LocationData({
    required double lat,
    required double lng,
    required int count,
  }) = _LocationData;

  factory LocationData.fromJson(Map<String, dynamic> json) =>
      _$LocationDataFromJson(json);
}

@freezed
class DateRange with _$DateRange {
  const factory DateRange({
    required int startAt,
    required int endAt,
  }) = _DateRange;

  factory DateRange.fromJson(Map<String, dynamic> json) =>
      _$DateRangeFromJson(json);
}

@freezed
class AreaData with _$AreaData {
  const factory AreaData({
    required String id,
    required String name,
    required int count,
  }) = _AreaData;

  factory AreaData.fromJson(Map<String, dynamic> json) =>
      _$AreaDataFromJson(json);
}

@freezed
class AnalyticsOverview with _$AnalyticsOverview {
  const factory AnalyticsOverview({
    required CounterData counters,
    required List<ViewDataPoint> views,
    required List<MetricItem> countries,
    required List<MetricItem> cities,
    required List<MetricItem> referrers,
    required List<MetricItem> browsers,
    required List<MetricItem> os,
    required List<MetricItem> devices,
  }) = _AnalyticsOverview;

  factory AnalyticsOverview.fromJson(Map<String, dynamic> json) =>
      _$AnalyticsOverviewFromJson(json);
}
