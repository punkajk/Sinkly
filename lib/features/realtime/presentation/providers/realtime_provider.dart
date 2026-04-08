import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/api_client.dart';

class RealtimeEvent {
  final String id;
  final String slug;
  final String? referrer;
  final String? country;
  final String? city;
  final String? browser;
  final String? os;
  final String? device;
  final DateTime timestamp;

  const RealtimeEvent({
    required this.id,
    required this.slug,
    this.referrer,
    this.country,
    this.city,
    this.browser,
    this.os,
    this.device,
    required this.timestamp,
  });

  factory RealtimeEvent.fromJson(Map<String, dynamic> json) => RealtimeEvent(
        id: json['id'] as String? ?? DateTime.now().millisecondsSinceEpoch.toString(),
        slug: json['slug'] as String? ?? '',
        referrer: json['referrer'] as String?,
        country: json['country'] as String?,
        city: json['city'] as String?,
        browser: json['browser'] as String?,
        os: json['os'] as String?,
        device: json['device'] as String?,
        timestamp: json['timestamp'] != null
            ? DateTime.fromMillisecondsSinceEpoch(
                (json['timestamp'] as int) * 1000)
            : DateTime.now(),
      );
}

class RealtimeState {
  final List<RealtimeEvent> events;
  final bool isConnected;
  final String? error;

  const RealtimeState({
    this.events = const [],
    this.isConnected = false,
    this.error,
  });

  RealtimeState copyWith({
    List<RealtimeEvent>? events,
    bool? isConnected,
    String? error,
  }) =>
      RealtimeState(
        events: events ?? this.events,
        isConnected: isConnected ?? this.isConnected,
        error: error,
      );
}

final realtimeProvider =
    StateNotifierProvider<RealtimeNotifier, RealtimeState>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return RealtimeNotifier(apiClient);
});

class RealtimeNotifier extends StateNotifier<RealtimeState> {
  final ApiClient _apiClient;
  Timer? _pollTimer;
  static const _pollInterval = Duration(seconds: 5);
  static const _maxEvents = 100;

  RealtimeNotifier(this._apiClient) : super(const RealtimeState());

  void connect() {
    if (state.isConnected) return;

    state = state.copyWith(isConnected: true, error: null);
    _startPolling();
  }

  void disconnect() {
    _pollTimer?.cancel();
    _pollTimer = null;
    state = state.copyWith(isConnected: false);
  }

  void _startPolling() {
    _fetchEvents();
    _pollTimer = Timer.periodic(_pollInterval, (_) => _fetchEvents());
  }

  Future<void> _fetchEvents() async {
    if (!state.isConnected) return;

    final result = await _apiClient.get<Map<String, dynamic>>(
      AppConstants.logsEndpoint,
    );

    result.when(
      success: (data) {
        final newEvents = (data['logs'] as List? ?? [])
            .map((e) => RealtimeEvent.fromJson(e as Map<String, dynamic>))
            .toList();

        // Filter out events we already have
        final existingIds = state.events.map((e) => e.id).toSet();
        final uniqueNewEvents =
            newEvents.where((e) => !existingIds.contains(e.id)).toList();

        if (uniqueNewEvents.isNotEmpty) {
          final allEvents = [...uniqueNewEvents, ...state.events];
          // Limit to max events
          final limitedEvents = allEvents.take(_maxEvents).toList();
          state = state.copyWith(events: limitedEvents);
        }
      },
      failure: (message, code) {
        state = state.copyWith(error: message);
      },
    );
  }

  void clearEvents() {
    state = state.copyWith(events: []);
  }

  @override
  void dispose() {
    disconnect();
    super.dispose();
  }
}
