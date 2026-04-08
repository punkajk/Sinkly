import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/config/hive_config.dart';
import '../../../../core/constants/app_constants.dart';

class AppSettings {
  final ThemeMode themeMode;
  final Locale? locale;

  const AppSettings({
    this.themeMode = ThemeMode.system,
    this.locale,
  });

  AppSettings copyWith({
    ThemeMode? themeMode,
    Locale? locale,
  }) =>
      AppSettings(
        themeMode: themeMode ?? this.themeMode,
        locale: locale ?? this.locale,
      );
}

final settingsProvider =
    StateNotifierProvider<SettingsNotifier, AppSettings>((ref) {
  return SettingsNotifier();
});

class SettingsNotifier extends StateNotifier<AppSettings> {
  late final Box _box;

  SettingsNotifier() : super(const AppSettings()) {
    _box = HiveConfig.settingsBoxInstance;
    _loadSettings();
  }

  void _loadSettings() {
    final themeModeIndex = _box.get(AppConstants.themeModeKey, defaultValue: 0) as int;
    final localeCode = _box.get(AppConstants.localeKey) as String?;

    state = AppSettings(
      themeMode: ThemeMode.values[themeModeIndex],
      locale: localeCode != null ? Locale(localeCode) : null,
    );
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _box.put(AppConstants.themeModeKey, mode.index);
    state = state.copyWith(themeMode: mode);
  }

  Future<void> setLocale(Locale? locale) async {
    if (locale != null) {
      await _box.put(AppConstants.localeKey, locale.languageCode);
    } else {
      await _box.delete(AppConstants.localeKey);
    }
    state = state.copyWith(locale: locale);
  }

  Future<void> clearCache() async {
    await HiveConfig.cacheBoxInstance.clear();
  }
}
