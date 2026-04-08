import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/hive_config.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/server_local_datasource.dart';
import '../../domain/entities/server.dart';

// Local datasource provider
final serverLocalDatasourceProvider = Provider<ServerLocalDatasource>((ref) {
  final box = HiveConfig.serversBoxInstance;
  return ServerLocalDatasourceImpl(box);
});

// All servers provider
final serversProvider = StateNotifierProvider<ServersNotifier, List<Server>>((ref) {
  final datasource = ref.watch(serverLocalDatasourceProvider);
  return ServersNotifier(datasource);
});

// Active server provider
final activeServerProvider = Provider<Server?>((ref) {
  final servers = ref.watch(serversProvider);
  try {
    return servers.firstWhere((s) => s.isActive);
  } catch (_) {
    return null;
  }
});

// Server verification provider
final verifyServerProvider = FutureProvider.family<Result<bool>, ({String url, String token})>(
  (ref, params) async {
    final apiClient = ref.read(apiClientProvider);
    return apiClient.verifyServer(params.url, params.token);
  },
);

class ServersNotifier extends StateNotifier<List<Server>> {
  final ServerLocalDatasource _datasource;

  ServersNotifier(this._datasource) : super([]) {
    _loadServers();
  }

  void _loadServers() {
    final models = _datasource.getAllServers();
    state = models.map(_modelToEntity).toList();
  }

  Future<void> addServer(Server server) async {
    final model = _entityToModel(server);
    await _datasource.saveServer(model);
    _loadServers();
  }

  Future<void> updateServer(Server server) async {
    final model = _entityToModel(server);
    await _datasource.saveServer(model);
    _loadServers();
  }

  Future<void> deleteServer(String id) async {
    await _datasource.deleteServer(id);
    _loadServers();
  }

  Future<void> setActiveServer(String id) async {
    await _datasource.setActiveServer(id);
    _loadServers();
  }

  Future<void> clearActiveServer() async {
    await _datasource.clearActiveServer();
    _loadServers();
  }

  Server _modelToEntity(ServerModel model) => Server(
        id: model.id,
        name: model.name,
        url: model.url,
        token: model.token,
        isActive: model.isActive,
        lastConnected: model.lastConnected,
      );

  ServerModel _entityToModel(Server entity) => ServerModel(
        id: entity.id,
        name: entity.name,
        url: entity.url,
        token: entity.token,
        isActive: entity.isActive,
        lastConnected: entity.lastConnected,
      );
}
