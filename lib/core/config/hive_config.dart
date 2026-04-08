import 'package:hive_flutter/hive_flutter.dart';

import '../../features/server/data/datasources/server_local_datasource.dart';

class HiveConfig {
  static const String serversBox = 'servers';
  static const String settingsBox = 'settings';
  static const String cacheBox = 'cache';

  static Future<void> initialize() async {
    // Register adapters
    Hive.registerAdapter(ServerModelAdapter());

    // Open boxes
    await Hive.openBox<ServerModel>(serversBox);
    await Hive.openBox(settingsBox);
    await Hive.openBox(cacheBox);
  }

  static Box<ServerModel> get serversBoxInstance =>
      Hive.box<ServerModel>(serversBox);

  static Box get settingsBoxInstance => Hive.box(settingsBox);

  static Box get cacheBoxInstance => Hive.box(cacheBox);
}
