import 'package:flutter/material.dart';

import 'app.dart';
import 'services/local_storage_service.dart';
import 'state/network_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = await LocalStorageService.create();
  final controller = NetworkController(storage: storage);
  await controller.load();
  runApp(NetworkNookApp(controller: controller));
}
