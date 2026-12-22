import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'widgets/app_shell.dart';

class NetworkNookApp extends StatelessWidget {
  const NetworkNookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NetworkNook',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: const AppShell(),
    );
  }
}
