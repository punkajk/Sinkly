import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/link.dart';
import '../providers/links_provider.dart';
import '../widgets/create_link_sheet.dart';
import '../widgets/link_card.dart';

class LinksScreen extends ConsumerStatefulWidget {
  const LinksScreen({super.key});

  @override
  ConsumerState<LinksScreen> createState() => _LinksScreenState();
}

class _LinksScreenState extends ConsumerState<LinksScreen> {
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(linksProvider.notifier).loadMore();
    }
  }

  void _showCreateLinkSheet() {
    if (Platform.isIOS) {
      showCupertinoModalPopup(
        context: context,
        builder: (context) => const CreateLinkSheet(),
      );
    } else {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        builder: (context) => const CreateLinkSheet(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final linksState = ref.watch(linksProvider);
    final l10n = AppLocalizations.of(context);

    if (Platform.isIOS) {
      return CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: Text(l10n.links),
          trailing: CupertinoButton(
            padding: EdgeInsets.zero,
            child: const Icon(CupertinoIcons.add),
            onPressed: _showCreateLinkSheet,
          ),
        ),
        child: SafeArea(
          child: _buildContent(context, linksState, l10n),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.links),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: Implement search
            },
          ),
        ],
      ),
      body: _buildContent(context, linksState, l10n),
      floatingActionButton: FloatingActionButton(
        onPressed: _showCreateLinkSheet,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    LinksState linksState,
    AppLocalizations l10n,
  ) {
    if (linksState.isLoading && linksState.links.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (linksState.error != null && linksState.links.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              linksState.error!,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ref.read(linksProvider.notifier).refresh(),
              child: Text(l10n.retry),
            ),
          ],
        ),
      );
    }

    if (linksState.links.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.link_off,
              size: 64,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 16),
            Text(
              l10n.noLinks,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _showCreateLinkSheet,
              icon: const Icon(Icons.add),
              label: Text(l10n.createLink),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => ref.read(linksProvider.notifier).refresh(),
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.all(16),
        itemCount: linksState.links.length + (linksState.hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == linksState.links.length) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: CircularProgressIndicator(),
              ),
            );
          }

          final link = linksState.links[index];
          return LinkCard(
            link: link,
            onTap: () {
              // TODO: Navigate to link detail
            },
            onCopy: () => _copyLink(context, link, l10n),
            onShare: () => _shareLink(link),
            onDelete: () => _deleteLink(context, ref, link, l10n),
          );
        },
      ),
    );
  }

  void _copyLink(BuildContext context, Link link, AppLocalizations l10n) {
    // TODO: Build proper short link URL
    final shortUrl = link.slug;
    Clipboard.setData(ClipboardData(text: shortUrl));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.copied)),
    );
  }

  void _shareLink(Link link) {
    // TODO: Build proper short link URL
    final shortUrl = link.slug;
    Share.share(shortUrl);
  }

  void _deleteLink(
    BuildContext context,
    WidgetRef ref,
    Link link,
    AppLocalizations l10n,
  ) {
    if (Platform.isIOS) {
      showCupertinoDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: Text(l10n.deleteLink),
          content: Text(l10n.deleteLinkConfirm),
          actions: [
            CupertinoDialogAction(
              child: Text(l10n.cancel),
              onPressed: () => Navigator.pop(context),
            ),
            CupertinoDialogAction(
              isDestructiveAction: true,
              child: Text(l10n.delete),
              onPressed: () {
                ref.read(linksProvider.notifier).deleteLink(link.slug);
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
          title: Text(l10n.deleteLink),
          content: Text(l10n.deleteLinkConfirm),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () {
                ref.read(linksProvider.notifier).deleteLink(link.slug);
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
