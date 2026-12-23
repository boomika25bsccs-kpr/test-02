import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../core/utils/date_utils.dart';
import '../models/contact.dart';
import '../models/conversation_note.dart';
import '../models/follow_up_reminder.dart';
import '../models/intro_suggestion.dart';
import '../state/network_controller.dart';
import '../widgets/contact_avatar.dart';
import '../widgets/health_indicator.dart';
import '../widgets/section_header.dart';
import '../widgets/source_badge.dart';
import 'contact_form_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    this.onNavigateTab,
  });

  final ValueChanged<int>? onNavigateTab;

  void _openTab(int index) => onNavigateTab?.call(index);

  void _showMilestoneHint(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final controller = NetworkScope.of(context);
    final colors = NetworkColors.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final totalContacts = controller.contacts.length;
    final overdueCount = controller.overdueCount();
    final dueTodayCount = controller.dueTodayCount();
    final introCount = controller.introSuggestions.length;
    final attention = controller.attentionReminders().take(4).toList();
    final recentNotes = controller.recentNotes.take(3).toList();
    final featuredIntro = controller.featuredIntro;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              _PulseHeroBanner(
                totalContacts: totalContacts,
                dueCount: overdueCount + dueTodayCount,
                introCount: introCount,
                onAddContact: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const ContactFormScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = constraints.maxWidth >= 680 ? 4 : 2;
                  return GridView.count(
                    crossAxisCount: crossAxisCount,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: constraints.maxWidth >= 680 ? 1.5 : 1.75,
                    children: <Widget>[
                      _StatCard(
                        icon: Icons.people_outline,
                        label: 'Connections',
                        value: '$totalContacts',
                        subtitle: 'Saved offline',
                        accent: colors.info,
                        containerColor: colors.infoContainer,
                        onTap: () => _openTab(1),
                      ),
                      _StatCard(
                        icon: Icons.warning_amber_rounded,
                        label: 'Overdue',
                        value: '$overdueCount',
                        subtitle: overdueCount == 0
                            ? 'All caught up'
                            : 'Need follow-up',
                        accent: overdueCount > 0 ? colors.overdue : colors.healthy,
                        containerColor: overdueCount > 0
                            ? colors.overdueContainer
                            : colors.healthyContainer,
                        onTap: () => _openTab(2),
                      ),
                      _StatCard(
                        icon: Icons.today_outlined,
                        label: 'Due Today',
                        value: '$dueTodayCount',
                        subtitle: 'Scheduled nudges',
                        accent: colors.amber,
                        containerColor: colors.amberContainer,
                        onTap: () => _openTab(2),
                      ),
                      _StatCard(
                        icon: Icons.connect_without_contact_outlined,
                        label: 'Warm Intros',
                        value: '$introCount',
                        subtitle: 'High-fit matches',
                        accent: colorScheme.primary,
                        containerColor: colorScheme.primaryContainer,
                        onTap: () => _openTab(3),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 20),
              SectionHeader(
                title: 'Quick Actions',
                subtitle: 'Keep context fresh in one tap',
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: <Widget>[
                  FilledButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const ContactFormScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.person_add_alt_1_outlined, size: 18),
                    label: const Text('Add Contact'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {
                      _showMilestoneHint(
                        context,
                        'Full conversation note logging arrives in M4.',
                      );
                    },
                    icon: const Icon(Icons.chat_bubble_outline, size: 18),
                    label: const Text('Log Note'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _openTab(2),
                    icon: const Icon(Icons.notification_add_outlined, size: 18),
                    label: const Text('Follow-ups'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _openTab(3),
                    icon: const Icon(Icons.auto_awesome_outlined, size: 18),
                    label: const Text('Find Intro'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              SectionHeader(
                title: 'Follow-ups Needing Attention',
                subtitle: attention.isEmpty
                    ? 'You are completely caught up for today'
                    : '${attention.length} reminder${attention.length == 1 ? '' : 's'} due now',
                actionLabel: 'See all',
                onAction: () => _openTab(2),
              ),
              const SizedBox(height: 8),
              if (attention.isEmpty)
                Card(
                  color: colors.healthyContainer.withAlpha(110),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: <Widget>[
                        Icon(Icons.check_circle_outline, color: colors.healthy),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'No overdue or due-today follow-ups. Nice momentum!',
                            style: textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onSurface,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                Column(
                  children: attention.map((reminder) {
                    final contact = controller.contactById(reminder.contactId);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _AttentionReminderCard(
                        reminder: reminder,
                        contactName: contact?.fullName ?? 'Unknown contact',
                        contactHeadline: contact?.headline ?? '',
                        onComplete: () =>
                            controller.toggleReminderComplete(reminder.id),
                        onSnooze: () =>
                            controller.snoozeReminder(reminder.id, 3),
                      ),
                    );
                  }).toList(),
                ),
              if (featuredIntro != null) ...<Widget>[
                const SizedBox(height: 20),
                SectionHeader(
                  title: 'Featured Warm Introduction',
                  subtitle: 'Offline match based on shared topics and needs',
                  actionLabel: 'Explore',
                  onAction: () => _openTab(3),
                ),
                const SizedBox(height: 8),
                _FeaturedIntroCard(
                  suggestion: featuredIntro,
                  onTapExplore: () => _openTab(3),
                ),
              ],
              const SizedBox(height: 20),
              SectionHeader(
                title: 'Recent Conversation Notes',
                subtitle: 'Latest context captured with your network',
                actionLabel: 'Contacts',
                onAction: () => _openTab(1),
              ),
              const SizedBox(height: 8),
              if (recentNotes.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'No conversation notes yet. Add a note to remember key details.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                )
              else
                Column(
                  children: recentNotes.map((note) {
                    final contact = controller.contactById(note.contactId);
                    final health = contact == null
                        ? RelationshipHealth.fresh
                        : controller.healthFor(contact);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _RecentNoteCard(
                        note: note,
                        contactName: contact?.fullName ?? 'Unknown contact',
                        contactSource: contact?.source,
                        health: health,
                      ),
                    );
                  }).toList(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PulseHeroBanner extends StatelessWidget {
  const _PulseHeroBanner({
    required this.totalContacts,
    required this.dueCount,
    required this.introCount,
    required this.onAddContact,
  });

  final int totalContacts;
  final int dueCount;
  final int introCount;
  final VoidCallback onAddContact;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final summaryText = dueCount > 0
        ? '$dueCount follow-up${dueCount == 1 ? '' : 's'} due now and $introCount warm intro idea${introCount == 1 ? '' : 's'} ready.'
        : 'All follow-ups are up to date across $totalContacts contacts.';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: <Color>[
            colorScheme.primaryContainer,
            colorScheme.secondaryContainer,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: colorScheme.surface.withAlpha(200),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.offline_pin_outlined,
                        size: 14,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        'Offline-first CRM',
                        style: textTheme.labelSmall?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Your Networking Pulse',
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                    color: colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  summaryText,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onPrimaryContainer.withAlpha(220),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          IconButton.filled(
            tooltip: 'Add contact',
            onPressed: onAddContact,
            icon: const Icon(Icons.person_add_alt_1),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.subtitle,
    required this.accent,
    required this.containerColor,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final String subtitle;
  final Color accent;
  final Color containerColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Flexible(
                    child: Text(
                      label,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: containerColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(icon, size: 16, color: accent),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    value,
                    style: textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      height: 1.05,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AttentionReminderCard extends StatelessWidget {
  const _AttentionReminderCard({
    required this.reminder,
    required this.contactName,
    required this.contactHeadline,
    required this.onComplete,
    required this.onSnooze,
  });

  final FollowUpReminder reminder;
  final String contactName;
  final String contactHeadline;
  final VoidCallback onComplete;
  final VoidCallback onSnooze;

  @override
  Widget build(BuildContext context) {
    final colors = NetworkColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final overdue = NetworkDateUtils.isOverdue(reminder.dueDate);
    final badgeFg = overdue ? colors.overdue : colors.amber;
    final badgeBg = overdue ? colors.overdueContainer : colors.amberContainer;

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 14, 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            IconButton(
              tooltip: 'Mark done',
              onPressed: onComplete,
              icon: Icon(
                Icons.radio_button_unchecked,
                color: badgeFg,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: <Widget>[
                      Text(
                        reminder.title,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: badgeBg,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          NetworkDateUtils.formatDueLabel(reminder.dueDate),
                          style: TextStyle(
                            color: badgeFg,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    contactHeadline.isEmpty
                        ? contactName
                        : '$contactName · $contactHeadline',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (reminder.note.isNotEmpty) ...<Widget>[
                    const SizedBox(height: 4),
                    Text(
                      reminder.note,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            TextButton(
              onPressed: onSnooze,
              child: const Text('+3d'),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeaturedIntroCard extends StatelessWidget {
  const _FeaturedIntroCard({
    required this.suggestion,
    required this.onTapExplore,
  });

  final IntroSuggestion suggestion;
  final VoidCallback onTapExplore;

  @override
  Widget build(BuildContext context) {
    final colors = NetworkColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      color: colorScheme.surface,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                ContactAvatar(name: suggestion.contactA.fullName, radius: 19),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Icon(
                    Icons.sync_alt,
                    size: 18,
                    color: colors.amber,
                  ),
                ),
                ContactAvatar(name: suggestion.contactB.fullName, radius: 19),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        '${suggestion.contactA.fullName} × ${suggestion.contactB.fullName}',
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Match score: ${suggestion.score}',
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.amber,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...suggestion.reasons.take(2).map(
                  (reason) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Icon(
                          Icons.auto_awesome,
                          size: 14,
                          color: colorScheme.primary,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            reason,
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.tonalIcon(
                onPressed: onTapExplore,
                icon: const Icon(Icons.mail_outline, size: 16),
                label: const Text('Review Draft'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentNoteCard extends StatelessWidget {
  const _RecentNoteCard({
    required this.note,
    required this.contactName,
    required this.contactSource,
    required this.health,
  });

  final ConversationNote note;
  final String contactName;
  final ContactSource? contactSource;
  final RelationshipHealth health;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            ContactAvatar(name: contactName, radius: 18),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          contactName,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Text(
                        NetworkDateUtils.relativeTime(note.occurredAt),
                        style: textTheme.labelSmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    note.title,
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (note.summary.isNotEmpty) ...<Widget>[
                    const SizedBox(height: 4),
                    Text(
                      note.summary,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: <Widget>[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          note.channel.label,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: colorScheme.onSecondaryContainer,
                          ),
                        ),
                      ),
                      if (contactSource != null)
                        SourceBadge(source: contactSource!),
                      HealthIndicator(health: health),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
