import 'package:hive/hive.dart';

class ServerModel extends HiveObject {
  String id;
  String name;
  String url;
  String token;
  bool isActive;
  DateTime? lastConnected;

  ServerModel({
    required this.id,
    required this.name,
    required this.url,
    required this.token,
    this.isActive = false,
    this.lastConnected,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'url': url,
        'token': token,
        'isActive': isActive,
        'lastConnected': lastConnected?.toIso8601String(),
      };

  factory ServerModel.fromJson(Map<String, dynamic> json) => ServerModel(
        id: json['id'] as String,
        name: json['name'] as String,
        url: json['url'] as String,
        token: json['token'] as String,
        isActive: json['isActive'] as bool? ?? false,
        lastConnected: json['lastConnected'] != null
            ? DateTime.parse(json['lastConnected'] as String)
            : null,
      );
}

class ServerModelAdapter extends TypeAdapter<ServerModel> {
  @override
  final int typeId = 0;

  @override
  ServerModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ServerModel(
      id: fields[0] as String,
      name: fields[1] as String,
      url: fields[2] as String,
      token: fields[3] as String,
      isActive: fields[4] as bool? ?? false,
      lastConnected: fields[5] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, ServerModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.url)
      ..writeByte(3)
      ..write(obj.token)
      ..writeByte(4)
      ..write(obj.isActive)
      ..writeByte(5)
      ..write(obj.lastConnected);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ServerModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

abstract class ServerLocalDatasource {
  List<ServerModel> getAllServers();
  ServerModel? getServer(String id);
  ServerModel? getActiveServer();
  Future<void> saveServer(ServerModel server);
  Future<void> deleteServer(String id);
  Future<void> setActiveServer(String id);
  Future<void> clearActiveServer();
}

class ServerLocalDatasourceImpl implements ServerLocalDatasource {
  final Box<ServerModel> _box;

  ServerLocalDatasourceImpl(this._box);

  @override
  List<ServerModel> getAllServers() => _box.values.toList();

  @override
  ServerModel? getServer(String id) => _box.get(id);

  @override
  ServerModel? getActiveServer() {
    try {
      return _box.values.firstWhere((s) => s.isActive);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> saveServer(ServerModel server) async {
    await _box.put(server.id, server);
  }

  @override
  Future<void> deleteServer(String id) async {
    await _box.delete(id);
  }

  @override
  Future<void> setActiveServer(String id) async {
    // Deactivate all servers first
    for (final server in _box.values) {
      if (server.isActive) {
        server.isActive = false;
        await server.save();
      }
    }

    // Activate the selected server
    final server = _box.get(id);
    if (server != null) {
      server.isActive = true;
      server.lastConnected = DateTime.now();
      await server.save();
    }
  }

  @override
  Future<void> clearActiveServer() async {
    for (final server in _box.values) {
      if (server.isActive) {
        server.isActive = false;
        await server.save();
      }
    }
  }
}
