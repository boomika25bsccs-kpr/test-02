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
    final colorScheme = Theme.of(context).colorScheme;
    final icon = switch (source) {
      ContactSource.event => Icons.event_outlined,
      ContactSource.internship => Icons.work_outline,
      ContactSource.online => Icons.public_outlined,
      ContactSource.other => Icons.person_pin_circle_outlined,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 13, color: colorScheme.onSurfaceVariant),
          const SizedBox(width: 4),
          Text(
            source.label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
