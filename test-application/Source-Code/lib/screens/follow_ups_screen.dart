import 'package:flutter/material.dart';

import '../widgets/empty_state.dart';

class FollowUpsScreen extends StatelessWidget {
  const FollowUpsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.event_note_outlined,
      title: 'Follow-ups Queue',
      message: 'Grouped follow-up reminders will be added in M5.',
    );
  }
}
