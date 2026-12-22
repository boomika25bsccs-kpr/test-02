import 'package:flutter/material.dart';

import '../screens/contacts_screen.dart';
import '../screens/follow_ups_screen.dart';
import '../screens/home_screen.dart';
import '../screens/intros_screen.dart';
import '../screens/settings_screen.dart';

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

  static const List<Widget> _screens = <Widget>[
    HomeScreen(),
    ContactsScreen(),
    FollowUpsScreen(),
    IntrosScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        actions: <Widget>[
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
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            selectedIcon: Icon(Icons.people),
            label: 'Contacts',
          ),
          NavigationDestination(
            icon: Icon(Icons.event_note_outlined),
            selectedIcon: Icon(Icons.event_note),
            label: 'Follow-ups',
          ),
          NavigationDestination(
            icon: Icon(Icons.connect_without_contact_outlined),
            selectedIcon: Icon(Icons.connect_without_contact),
            label: 'Intros',
          ),
        ],
      ),
    );
  }
}
