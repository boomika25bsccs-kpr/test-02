import 'package:flutter/material.dart';

enum RelationshipHealth { fresh, dueSoon, overdue }

class HealthIndicator extends StatelessWidget {
  const HealthIndicator({
    super.key,
    required this.health,
  });

  final RelationshipHealth health;

  @override
  Widget build(BuildContext context) {
    final label = switch (health) {
      RelationshipHealth.fresh => 'Fresh',
      RelationshipHealth.dueSoon => 'Due soon',
      RelationshipHealth.overdue => 'Overdue',
    };
    return Chip(
      label: Text(label),
      visualDensity: VisualDensity.compact,
    );
  }
}
