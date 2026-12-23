import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

enum RelationshipHealth { fresh, dueSoon, overdue }

class HealthIndicator extends StatelessWidget {
  const HealthIndicator({
    super.key,
    required this.health,
  });

  final RelationshipHealth health;

  @override
  Widget build(BuildContext context) {
    final colors = NetworkColors.of(context);
    final (label, fg, bg) = switch (health) {
      RelationshipHealth.fresh => ('Fresh', colors.healthy, colors.healthyContainer),
      RelationshipHealth.dueSoon => ('Due soon', colors.amber, colors.amberContainer),
      RelationshipHealth.overdue => ('Overdue', colors.overdue, colors.overdueContainer),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: fg,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: fg,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
