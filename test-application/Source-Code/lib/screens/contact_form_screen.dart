import 'package:flutter/material.dart';

import '../widgets/empty_state.dart';

class ContactFormScreen extends StatelessWidget {
  const ContactFormScreen({super.key, this.contactId});

  final String? contactId;

  @override
  Widget build(BuildContext context) {
    final isEditing = contactId != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Contact' : 'Add Contact'),
      ),
      body: const EmptyState(
        icon: Icons.edit_outlined,
        title: 'Contact Form',
        message: 'Validated contact form will be added in M3.',
      ),
    );
  }
}
