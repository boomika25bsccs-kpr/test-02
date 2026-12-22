import 'package:flutter/material.dart';

import '../widgets/empty_state.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.people_outline,
      title: 'Contacts Directory',
      message: 'Searchable contacts list will be added in M2.',
    );
  }
}
