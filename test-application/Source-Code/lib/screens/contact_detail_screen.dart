import 'package:flutter/material.dart';

import '../widgets/empty_state.dart';

class ContactDetailScreen extends StatelessWidget {
  const ContactDetailScreen({super.key, this.contactId = ''});

  final String contactId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact Details')),
      body: const EmptyState(
        icon: Icons.person_outline,
        title: 'Contact Profile',
        message: 'Contact profile and notes timeline will be added in M3–M4.',
      ),
    );
  }
}
