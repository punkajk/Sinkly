import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/router/app_router.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../server/presentation/providers/server_provider.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final activeServer = ref.watch(activeServerProvider);
    final l10n = AppLocalizations.of(context);

    if (Platform.isIOS) {
      return CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: Text(l10n.settings),
        ),
        child: SafeArea(
          child: _buildContent(context, ref, settings, activeServer, l10n),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settings),
      ),
      body: _buildContent(context, ref, settings, activeServer, l10n),
    );
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref,
    AppSettings settings,
    dynamic activeServer,
    AppLocalizations l10n,
  ) {
    return ListView(
      children: [
        // Active Server
        if (activeServer != null) ...[
          _buildSectionHeader(context, l10n.servers),
          ListTile(
            leading: const Icon(Icons.dns),
            title: Text(activeServer.name),
            subtitle: Text(activeServer.url),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.servers),
          ),
          const Divider(),
        ],

        // Appearance
        _buildSectionHeader(context, l10n.theme),
        ListTile(
          leading: const Icon(Icons.brightness_6),
          title: Text(l10n.theme),
          subtitle: Text(_getThemeModeName(settings.themeMode, l10n)),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _showThemeSelector(context, ref, settings, l10n),
        ),

        // Language
        ListTile(
          leading: const Icon(Icons.language),
          title: Text(l10n.language),
          subtitle: Text(_getLanguageName(settings.locale)),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _showLanguageSelector(context, ref, settings, l10n),
        ),
        const Divider(),

        // Cache
        _buildSectionHeader(context, 'Storage'),
        ListTile(
          leading: const Icon(Icons.cached),
          title: Text(l10n.clearCache),
          onTap: () async {
            await ref.read(settingsProvider.notifier).clearCache();
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.cacheCleared)),
              );
            }
          },
        ),
        const Divider(),

        // About
        _buildSectionHeader(context, l10n.about),
        FutureBuilder<PackageInfo>(
          future: PackageInfo.fromPlatform(),
          builder: (context, snapshot) {
            final version = snapshot.data?.version ?? '1.0.0';
            final buildNumber = snapshot.data?.buildNumber ?? '1';
            return ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(l10n.version),
              subtitle: Text('$version ($buildNumber)'),
            );
          },
        ),

        // Logout
        const Divider(),
        ListTile(
          leading: Icon(
            Icons.logout,
            color: Theme.of(context).colorScheme.error,
          ),
          title: Text(
            l10n.logout,
            style: TextStyle(
              color: Theme.of(context).colorScheme.error,
            ),
          ),
          onTap: () => _handleLogout(context, ref, l10n),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Theme.of(context).colorScheme.outline,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  String _getThemeModeName(ThemeMode mode, AppLocalizations l10n) {
    switch (mode) {
      case ThemeMode.light:
        return l10n.themeLight;
      case ThemeMode.dark:
        return l10n.themeDark;
      case ThemeMode.system:
        return l10n.themeSystem;
    }
  }

  String _getLanguageName(Locale? locale) {
    if (locale == null) return 'System';
    switch (locale.languageCode) {
      case 'en':
        return 'English';
      case 'zh':
        return locale.countryCode == 'TW' ? '繁體中文' : '简体中文';
      case 'de':
        return 'Deutsch';
      case 'fr':
        return 'Français';
      case 'th':
        return 'ไทย';
      case 'vi':
        return 'Tiếng Việt';
      default:
        return locale.languageCode;
    }
  }

  void _showThemeSelector(
    BuildContext context,
    WidgetRef ref,
    AppSettings settings,
    AppLocalizations l10n,
  ) {
    if (Platform.isIOS) {
      showCupertinoModalPopup(
        context: context,
        builder: (context) => CupertinoActionSheet(
          title: Text(l10n.theme),
          actions: [
            CupertinoActionSheetAction(
              onPressed: () {
                ref.read(settingsProvider.notifier).setThemeMode(ThemeMode.light);
                Navigator.pop(context);
              },
              child: Text(l10n.themeLight),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                ref.read(settingsProvider.notifier).setThemeMode(ThemeMode.dark);
                Navigator.pop(context);
              },
              child: Text(l10n.themeDark),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                ref.read(settingsProvider.notifier).setThemeMode(ThemeMode.system);
                Navigator.pop(context);
              },
              child: Text(l10n.themeSystem),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
        ),
      );
    } else {
      showModalBottomSheet(
        context: context,
        builder: (context) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.light_mode),
              title: Text(l10n.themeLight),
              trailing: settings.themeMode == ThemeMode.light
                  ? const Icon(Icons.check)
                  : null,
              onTap: () {
                ref.read(settingsProvider.notifier).setThemeMode(ThemeMode.light);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.dark_mode),
              title: Text(l10n.themeDark),
              trailing: settings.themeMode == ThemeMode.dark
                  ? const Icon(Icons.check)
                  : null,
              onTap: () {
                ref.read(settingsProvider.notifier).setThemeMode(ThemeMode.dark);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.brightness_auto),
              title: Text(l10n.themeSystem),
              trailing: settings.themeMode == ThemeMode.system
                  ? const Icon(Icons.check)
                  : null,
              onTap: () {
                ref.read(settingsProvider.notifier).setThemeMode(ThemeMode.system);
                Navigator.pop(context);
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      );
    }
  }

  void _showLanguageSelector(
    BuildContext context,
    WidgetRef ref,
    AppSettings settings,
    AppLocalizations l10n,
  ) {
    final languages = [
      (null, 'System'),
      (const Locale('en', 'US'), 'English'),
      (const Locale('zh', 'CN'), '简体中文'),
      (const Locale('zh', 'TW'), '繁體中文'),
      (const Locale('de', 'DE'), 'Deutsch'),
      (const Locale('fr', 'FR'), 'Français'),
      (const Locale('th', 'TH'), 'ไทย'),
      (const Locale('vi', 'VN'), 'Tiếng Việt'),
    ];

    showModalBottomSheet(
      context: context,
      builder: (context) => ListView(
        shrinkWrap: true,
        children: languages.map((lang) {
          final (locale, name) = lang;
          final isSelected = settings.locale?.languageCode == locale?.languageCode;
          return ListTile(
            title: Text(name),
            trailing: isSelected ? const Icon(Icons.check) : null,
            onTap: () {
              ref.read(settingsProvider.notifier).setLocale(locale);
              Navigator.pop(context);
            },
          );
        }).toList(),
      ),
    );
  }

  void _handleLogout(BuildContext context, WidgetRef ref, AppLocalizations l10n) {
    if (Platform.isIOS) {
      showCupertinoDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: Text(l10n.logout),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            CupertinoDialogAction(
              child: Text(l10n.cancel),
              onPressed: () => Navigator.pop(context),
            ),
            CupertinoDialogAction(
              isDestructiveAction: true,
              child: Text(l10n.logout),
              onPressed: () async {
                await ref.read(serversProvider.notifier).clearActiveServer();
                if (context.mounted) {
                  Navigator.pop(context);
                  context.go(AppRoutes.servers);
                }
              },
            ),
          ],
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(l10n.logout),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () async {
                await ref.read(serversProvider.notifier).clearActiveServer();
                if (context.mounted) {
                  Navigator.pop(context);
                  context.go(AppRoutes.servers);
                }
              },
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
              child: Text(l10n.logout),
            ),
          ],
        ),
      );
    }
  }
}
