import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/router/app_router.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/server.dart';
import '../providers/server_provider.dart';

class ServerFormScreen extends ConsumerStatefulWidget {
  final String? serverId;

  const ServerFormScreen({super.key, this.serverId});

  @override
  ConsumerState<ServerFormScreen> createState() => _ServerFormScreenState();
}

class _ServerFormScreenState extends ConsumerState<ServerFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _urlController = TextEditingController();
  final _tokenController = TextEditingController();

  bool _isLoading = false;
  bool _isVerifying = false;
  String? _errorMessage;

  bool get isEditing => widget.serverId != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) {
      _loadServer();
    }
  }

  void _loadServer() {
    final servers = ref.read(serversProvider);
    final server = servers.firstWhere(
      (s) => s.id == widget.serverId,
      orElse: () => throw Exception('Server not found'),
    );
    _nameController.text = server.name;
    _urlController.text = server.url;
    _tokenController.text = server.token;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _urlController.dispose();
    _tokenController.dispose();
    super.dispose();
  }

  Future<void> _verifyAndSave() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isVerifying = true;
      _errorMessage = null;
    });

    final apiClient = ref.read(apiClientProvider);
    final url = _normalizeUrl(_urlController.text.trim());
    final token = _tokenController.text.trim();

    final result = await apiClient.verifyServer(url, token);

    if (!mounted) return;

    setState(() {
      _isVerifying = false;
    });

    result.when(
      success: (_) => _saveServer(),
      failure: (message, code) {
        setState(() {
          _errorMessage = message;
        });
      },
    );
  }

  String _normalizeUrl(String url) {
    var normalized = url.trim();
    if (!normalized.startsWith('http://') && !normalized.startsWith('https://')) {
      normalized = 'https://$normalized';
    }
    if (normalized.endsWith('/')) {
      normalized = normalized.substring(0, normalized.length - 1);
    }
    return normalized;
  }

  Future<void> _saveServer() async {
    setState(() {
      _isLoading = true;
    });

    final server = Server(
      id: widget.serverId ?? DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      url: _normalizeUrl(_urlController.text.trim()),
      token: _tokenController.text.trim(),
    );

    if (isEditing) {
      await ref.read(serversProvider.notifier).updateServer(server);
    } else {
      await ref.read(serversProvider.notifier).addServer(server);
      // Set as active if it's the first server
      final servers = ref.read(serversProvider);
      if (servers.length == 1) {
        await ref.read(serversProvider.notifier).setActiveServer(server.id);
      }
    }

    if (mounted) {
      context.pop();
      // If this was the first server, navigate to links
      final activeServer = ref.read(activeServerProvider);
      if (activeServer != null) {
        context.go(AppRoutes.links);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    if (Platform.isIOS) {
      return CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: Text(isEditing ? l10n.editServer : l10n.addServer),
          trailing: _isLoading || _isVerifying
              ? const CupertinoActivityIndicator()
              : CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: _verifyAndSave,
                  child: Text(l10n.save),
                ),
        ),
        child: SafeArea(
          child: _buildForm(context, l10n),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? l10n.editServer : l10n.addServer),
        actions: [
          if (_isLoading || _isVerifying)
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            )
          else
            TextButton(
              onPressed: _verifyAndSave,
              child: Text(l10n.save),
            ),
        ],
      ),
      body: _buildForm(context, l10n),
    );
  }

  Widget _buildForm(BuildContext context, AppLocalizations l10n) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_errorMessage != null) ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.errorContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.error_outline,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _errorMessage!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
          TextFormField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: l10n.serverName,
              hintText: 'My Sink Server',
              prefixIcon: const Icon(Icons.label_outline),
            ),
            textInputAction: TextInputAction.next,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Name is required';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _urlController,
            decoration: InputDecoration(
              labelText: l10n.serverUrl,
              hintText: 'https://sink.example.com',
              prefixIcon: const Icon(Icons.link),
            ),
            keyboardType: TextInputType.url,
            textInputAction: TextInputAction.next,
            autocorrect: false,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'URL is required';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _tokenController,
            decoration: InputDecoration(
              labelText: l10n.serverToken,
              hintText: '********',
              prefixIcon: const Icon(Icons.key),
            ),
            obscureText: true,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _verifyAndSave(),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Token is required';
              }
              if (value.trim().length < 8) {
                return 'Token must be at least 8 characters';
              }
              return null;
            },
          ),
          const SizedBox(height: 24),
          if (_isVerifying)
            Center(
              child: Column(
                children: [
                  if (Platform.isIOS)
                    const CupertinoActivityIndicator()
                  else
                    const CircularProgressIndicator(),
                  const SizedBox(height: 8),
                  Text(l10n.connecting),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
