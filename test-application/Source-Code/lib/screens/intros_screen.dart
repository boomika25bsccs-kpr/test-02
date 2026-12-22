import 'package:flutter/material.dart';

import '../widgets/empty_state.dart';

class IntrosScreen extends StatelessWidget {
  const IntrosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.connect_without_contact_outlined,
      title: 'Warm Intros',
      message: 'Introduction suggestions and drafts will be added in M6.',
    );
  }
}
