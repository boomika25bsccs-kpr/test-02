import 'package:flutter/material.dart';

import '../models/app_settings.dart';
import '../screens/contacts_screen.dart';
import '../screens/follow_ups_screen.dart';
import '../screens/home_screen.dart';
import '../screens/intros_screen.dart';
import '../screens/settings_screen.dart';
import '../state/network_controller.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  static const List<String> _titles = <String>[
    'NetworkNook',
    'Contacts',
    'Follow-ups',
    'Warm Intros',
  ];

  void _selectTab(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final controller = NetworkScope.of(context);
    final dueBadgeCount = controller.activeDueBadgeCount();
    final themeIcon = switch (controller.settings.themeMode) {
      AppThemePreference.system => Icons.brightness_auto_outlined,
      AppThemePreference.light => Icons.light_mode_outlined,
      AppThemePreference.dark => Icons.dark_mode_outlined,
    };

    final screens = <Widget>[
      HomeScreen(onNavigateTab: _selectTab),
      const ContactsScreen(),
      const FollowUpsScreen(),
      const IntrosScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: <Widget>[
            if (_selectedIndex == 0) ...<Widget>[
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.hub_outlined,
                  size: 18,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: 10),
            ],
            Text(_titles[_selectedIndex]),
          ],
        ),
        actions: <Widget>[
          IconButton(
            tooltip: 'Switch theme (${controller.settings.themeMode.label})',
            icon: Icon(themeIcon),
            onPressed: controller.cycleThemeMode,
          ),
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const SettingsScreen(),
                ),
              );
            },
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectTab,
        destinations: <NavigationDestination>[
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: Icon(Icons.people_outline),
            selectedIcon: Icon(Icons.people),
            label: 'Contacts',
          ),
          NavigationDestination(
            icon: Badge.count(
              count: dueBadgeCount,
              isLabelVisible: dueBadgeCount > 0,
              child: const Icon(Icons.event_note_outlined),
            ),
            selectedIcon: Badge.count(
              count: dueBadgeCount,
              isLabelVisible: dueBadgeCount > 0,
              child: const Icon(Icons.event_note),
            ),
            label: 'Follow-ups',
          ),
          const NavigationDestination(
            icon: Icon(Icons.connect_without_contact_outlined),
            selectedIcon: Icon(Icons.connect_without_contact),
            label: 'Intros',
          ),
        ],
      ),
    );
  }
}
