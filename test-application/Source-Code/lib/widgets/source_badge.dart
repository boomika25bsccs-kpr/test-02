import 'package:flutter/material.dart';

import '../models/contact.dart';

class SourceBadge extends StatelessWidget {
  const SourceBadge({
    super.key,
    required this.source,
  });

  final ContactSource source;

  @override
  Widget build(BuildContext context) {
    final label = switch (source) {
      ContactSource.event => 'Event',
      ContactSource.internship => 'Internship',
      ContactSource.online => 'Online',
      ContactSource.other => 'Other',
    };
    return Chip(
      label: Text(label),
      visualDensity: VisualDensity.compact,
    );
  }
}
