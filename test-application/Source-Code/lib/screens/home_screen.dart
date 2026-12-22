import 'package:flutter/material.dart';

import '../widgets/empty_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.home_outlined,
      title: 'Home Dashboard',
      message: 'Relationship pulse and quick actions will be added in M1.',
    );
  }
}
