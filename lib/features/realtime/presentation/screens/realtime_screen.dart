import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';
import '../providers/realtime_provider.dart';

class RealtimeScreen extends ConsumerWidget {
  const RealtimeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final realtimeState = ref.watch(realtimeProvider);
    final l10n = AppLocalizations.of(context);

    if (Platform.isIOS) {
      return CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: Text(l10n.realtime),
          trailing: CupertinoButton(
            padding: EdgeInsets.zero,
            child: Icon(
              realtimeState.isConnected
                  ? CupertinoIcons.pause
                  : CupertinoIcons.play,
            ),
            onPressed: () {
              if (realtimeState.isConnected) {
                ref.read(realtimeProvider.notifier).disconnect();
              } else {
                ref.read(realtimeProvider.notifier).connect();
              }
            },
          ),
        ),
        child: SafeArea(
          child: _buildContent(context, ref, realtimeState, l10n),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.realtime),
        actions: [
          IconButton(
            icon: Icon(
              realtimeState.isConnected ? Icons.pause : Icons.play_arrow,
            ),
            onPressed: () {
              if (realtimeState.isConnected) {
                ref.read(realtimeProvider.notifier).disconnect();
              } else {
                ref.read(realtimeProvider.notifier).connect();
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () => ref.read(realtimeProvider.notifier).clearEvents(),
          ),
        ],
      ),
      body: _buildContent(context, ref, realtimeState, l10n),
    );
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref,
    RealtimeState state,
    AppLocalizations l10n,
  ) {
    return Column(
      children: [
        // Connection status
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          color: state.isConnected
              ? Colors.green.withValues(alpha: 0.1)
              : Colors.grey.withValues(alpha: 0.1),
          child: Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: state.isConnected ? Colors.green : Colors.grey,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                state.isConnected ? l10n.connected : l10n.disconnected,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const Spacer(),
              Text(
                '${state.events.length} ${l10n.liveEvents.toLowerCase()}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.outline,
                    ),
              ),
            ],
          ),
        ),
        // Events list
        Expanded(
          child: state.events.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.bolt_outlined,
                        size: 64,
                        color: Theme.of(context).colorScheme.outline,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.noEvents,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Theme.of(context).colorScheme.outline,
                            ),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  reverse: true,
                  padding: const EdgeInsets.all(16),
                  itemCount: state.events.length,
                  itemBuilder: (context, index) {
                    final event = state.events[index];
                    return _buildEventCard(context, event);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildEventCard(BuildContext context, RealtimeEvent event) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              Theme.of(context).colorScheme.primaryContainer,
          child: Icon(
            Icons.link,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        title: Text(
          '/${event.slug}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (event.referrer != null)
              Text(
                event.referrer!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            Row(
              children: [
                if (event.country != null) ...[
                  Text(event.country!),
                  const SizedBox(width: 8),
                ],
                if (event.browser != null) ...[
                  Text(event.browser!),
                  const SizedBox(width: 8),
                ],
                if (event.device != null) Text(event.device!),
              ],
            ),
          ],
        ),
        trailing: Text(
          _formatTime(event.timestamp),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.outline,
              ),
        ),
      ),
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final diff = now.difference(time);

    if (diff.inSeconds < 60) {
      return '${diff.inSeconds}s ago';
    } else if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m ago';
    } else {
      return '${time.hour}:${time.minute.toString().padLeft(2, '0')}';
    }
  }
}
