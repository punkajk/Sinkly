import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_router.dart';
import '../../../../l10n/app_localizations.dart';
import '../providers/server_provider.dart';

class ServerListScreen extends ConsumerWidget {
  const ServerListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final servers = ref.watch(serversProvider);
    final l10n = AppLocalizations.of(context);

    if (Platform.isIOS) {
      return CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: Text(l10n.servers),
          trailing: CupertinoButton(
            padding: EdgeInsets.zero,
            child: const Icon(CupertinoIcons.add),
            onPressed: () => context.push(AppRoutes.addServer),
          ),
        ),
        child: SafeArea(
          child: servers.isEmpty
              ? _buildEmptyState(context, l10n)
              : _buildServerList(context, ref, servers, l10n),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.servers),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push(AppRoutes.addServer),
          ),
        ],
      ),
      body: servers.isEmpty
          ? _buildEmptyState(context, l10n)
          : _buildServerList(context, ref, servers, l10n),
    );
  }

  Widget _buildEmptyState(BuildContext context, AppLocalizations l10n) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.dns_outlined,
            size: 64,
            color: Theme.of(context).colorScheme.outline,
          ),
          const SizedBox(height: 16),
          Text(
            l10n.noServers,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => context.push(AppRoutes.addServer),
            icon: const Icon(Icons.add),
            label: Text(l10n.addServer),
          ),
        ],
      ),
    );
  }

  Widget _buildServerList(
    BuildContext context,
    WidgetRef ref,
    List servers,
    AppLocalizations l10n,
  ) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: servers.length,
      itemBuilder: (context, index) {
        final server = servers[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: server.isActive
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(context).colorScheme.surfaceContainerHighest,
              child: Icon(
                server.isActive ? Icons.check : Icons.dns_outlined,
                color: server.isActive
                    ? Theme.of(context).colorScheme.onPrimary
                    : Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            title: Text(server.name),
            subtitle: Text(
              server.url,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: PopupMenuButton<String>(
              onSelected: (value) async {
                switch (value) {
                  case 'connect':
                    await ref.read(serversProvider.notifier).setActiveServer(server.id);
                    if (context.mounted) {
                      context.go(AppRoutes.links);
                    }
                    break;
                  case 'edit':
                    context.push(AppRoutes.editServer(server.id));
                    break;
                  case 'delete':
                    _showDeleteDialog(context, ref, server.id, l10n);
                    break;
                }
              },
              itemBuilder: (context) => [
                if (!server.isActive)
                  PopupMenuItem(
                    value: 'connect',
                    child: Row(
                      children: [
                        const Icon(Icons.login),
                        const SizedBox(width: 8),
                        Text(l10n.connected),
                      ],
                    ),
                  ),
                PopupMenuItem(
                  value: 'edit',
                  child: Row(
                    children: [
                      const Icon(Icons.edit),
                      const SizedBox(width: 8),
                      Text(l10n.edit),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete, color: Theme.of(context).colorScheme.error),
                      const SizedBox(width: 8),
                      Text(
                        l10n.delete,
                        style: TextStyle(color: Theme.of(context).colorScheme.error),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            onTap: () async {
              if (!server.isActive) {
                await ref.read(serversProvider.notifier).setActiveServer(server.id);
              }
              if (context.mounted) {
                context.go(AppRoutes.links);
              }
            },
          ),
        );
      },
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    WidgetRef ref,
    String serverId,
    AppLocalizations l10n,
  ) {
    if (Platform.isIOS) {
      showCupertinoDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: Text(l10n.deleteServer),
          content: Text(l10n.deleteServerConfirm),
          actions: [
            CupertinoDialogAction(
              child: Text(l10n.cancel),
              onPressed: () => Navigator.pop(context),
            ),
            CupertinoDialogAction(
              isDestructiveAction: true,
              child: Text(l10n.delete),
              onPressed: () {
                ref.read(serversProvider.notifier).deleteServer(serverId);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(l10n.deleteServer),
          content: Text(l10n.deleteServerConfirm),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () {
                ref.read(serversProvider.notifier).deleteServer(serverId);
                Navigator.pop(context);
              },
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
              child: Text(l10n.delete),
            ),
          ],
        ),
      );
    }
  }
}
