import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/metrics.dart';

class AnalyticsState {
  final bool isLoading;
  final String? error;
  final CounterData counters;
  final List<ViewDataPoint> views;
  final List<MetricItem> countries;
  final List<MetricItem> cities;
  final List<MetricItem> browsers;
  final List<MetricItem> os;
  final List<MetricItem> devices;
  final List<MetricItem> referrers;
  final DateRange? dateRange;

  const AnalyticsState({
    this.isLoading = false,
    this.error,
    this.counters = const CounterData(),
    this.views = const [],
    this.countries = const [],
    this.cities = const [],
    this.browsers = const [],
    this.os = const [],
    this.devices = const [],
    this.referrers = const [],
    this.dateRange,
  });

  AnalyticsState copyWith({
    bool? isLoading,
    String? error,
    CounterData? counters,
    List<ViewDataPoint>? views,
    List<MetricItem>? countries,
    List<MetricItem>? cities,
    List<MetricItem>? browsers,
    List<MetricItem>? os,
    List<MetricItem>? devices,
    List<MetricItem>? referrers,
    DateRange? dateRange,
  }) =>
      AnalyticsState(
        isLoading: isLoading ?? this.isLoading,
        error: error,
        counters: counters ?? this.counters,
        views: views ?? this.views,
        countries: countries ?? this.countries,
        cities: cities ?? this.cities,
        browsers: browsers ?? this.browsers,
        os: os ?? this.os,
        devices: devices ?? this.devices,
        referrers: referrers ?? this.referrers,
        dateRange: dateRange ?? this.dateRange,
      );
}

final analyticsProvider =
    StateNotifierProvider<AnalyticsNotifier, AnalyticsState>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return AnalyticsNotifier(apiClient);
});

class AnalyticsNotifier extends StateNotifier<AnalyticsState> {
  final ApiClient _apiClient;

  AnalyticsNotifier(this._apiClient) : super(const AnalyticsState()) {
    load();
  }

  Future<void> load({DateRange? dateRange}) async {
    state = state.copyWith(isLoading: true, error: null, dateRange: dateRange);

    final now = DateTime.now();
    final startAt = dateRange?.startAt ??
        (now.subtract(const Duration(days: 7)).millisecondsSinceEpoch ~/ 1000);
    final endAt = dateRange?.endAt ?? (now.millisecondsSinceEpoch ~/ 1000);

    // Load counters
    final countersResult = await _apiClient.get<Map<String, dynamic>>(
      AppConstants.statsCountersEndpoint,
      queryParameters: {
        'startAt': startAt,
        'endAt': endAt,
      },
    );

    // Load views
    final viewsResult = await _apiClient.get<Map<String, dynamic>>(
      AppConstants.statsViewsEndpoint,
      queryParameters: {
        'startAt': startAt,
        'endAt': endAt,
      },
    );

    // Load metrics
    final metricsResult = await _apiClient.get<Map<String, dynamic>>(
      AppConstants.statsMetricsEndpoint,
      queryParameters: {
        'startAt': startAt,
        'endAt': endAt,
      },
    );

    countersResult.when(
      success: (data) {
        state = state.copyWith(
          counters: CounterData.fromJson(data),
        );
      },
      failure: (message, code) {
        state = state.copyWith(error: message, isLoading: false);
        return;
      },
    );

    viewsResult.when(
      success: (data) {
        final viewsList = (data['views'] as List? ?? [])
            .map((e) => ViewDataPoint.fromJson(e as Map<String, dynamic>))
            .toList();
        state = state.copyWith(views: viewsList);
      },
      failure: (_, __) {},
    );

    metricsResult.when(
      success: (data) {
        state = state.copyWith(
          countries: _parseMetrics(data['countries']),
          cities: _parseMetrics(data['cities']),
          browsers: _parseMetrics(data['browsers']),
          os: _parseMetrics(data['os']),
          devices: _parseMetrics(data['devices']),
          referrers: _parseMetrics(data['referrers']),
          isLoading: false,
        );
      },
      failure: (message, code) {
        state = state.copyWith(error: message, isLoading: false);
      },
    );
  }

  List<MetricItem> _parseMetrics(dynamic data) {
    if (data == null) return [];
    return (data as List)
        .map((e) => MetricItem.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  void setDateRange(DateRange range) {
    load(dateRange: range);
  }
}
