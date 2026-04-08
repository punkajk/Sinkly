class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'Sink';
  static const String appVersion = '1.0.0';

  // Storage Keys
  static const String activeServerKey = 'active_server';
  static const String themeModeKey = 'theme_mode';
  static const String localeKey = 'locale';

  // API Endpoints
  static const String verifyEndpoint = '/api/verify';
  static const String linkListEndpoint = '/api/link/list';
  static const String linkSearchEndpoint = '/api/link/search';
  static const String linkQueryEndpoint = '/api/link/query';
  static const String linkCreateEndpoint = '/api/link/create';
  static const String linkEditEndpoint = '/api/link/edit';
  static const String linkDeleteEndpoint = '/api/link/delete';
  static const String linkUpsertEndpoint = '/api/link/upsert';
  static const String linkAiEndpoint = '/api/link/ai';
  static const String linkExportEndpoint = '/api/link/export';
  static const String linkImportEndpoint = '/api/link/import';
  static const String statsCountersEndpoint = '/api/stats/counters';
  static const String statsViewsEndpoint = '/api/stats/views';
  static const String statsMetricsEndpoint = '/api/stats/metrics';
  static const String logsEndpoint = '/api/logs';

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Validation
  static const int maxUrlLength = 2048;
  static const int maxSlugLength = 2048;
  static const int maxCommentLength = 2048;
  static const int minTokenLength = 8;
}
