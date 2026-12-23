import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'state/network_controller.dart';
import 'widgets/app_shell.dart';

class NetworkNookApp extends StatelessWidget {
  NetworkNookApp({super.key, NetworkController? controller})
      : controller = controller ?? NetworkController();

  final NetworkController controller;

  @override
  Widget build(BuildContext context) {
    return NetworkScope(
      controller: controller,
      child: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          return MaterialApp(
            title: 'NetworkNook',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: controller.settings.themeMode.toThemeMode(),
            home: const AppShell(),
          );
        },
      ),
    );
  }
}
