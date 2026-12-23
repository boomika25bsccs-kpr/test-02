import '../models/contact.dart';
import '../models/conversation_note.dart';
import '../models/follow_up_reminder.dart';

class SeedDataBundle {
  const SeedDataBundle({
    required this.contacts,
    required this.notes,
    required this.reminders,
  });

  final List<Contact> contacts;
  final List<ConversationNote> notes;
  final List<FollowUpReminder> reminders;
}

class SeedDataService {
  const SeedDataService();

  SeedDataBundle build({DateTime? now}) {
    final ref = now ?? DateTime.now();
    final today = DateTime(ref.year, ref.month, ref.day);

    final contacts = <Contact>[
      Contact(
        id: 'c_ananya',
        fullName: 'Ananya Rao',
        role: 'Senior Flutter Engineer',
        company: 'ClearPay Labs',
        email: 'ananya.rao@clearpay.example',
        handle: '@ananya_flutters',
        source: ContactSource.event,
        metContext: 'Flutter Meetup Bengaluru',
        metDate: today.subtract(const Duration(days: 42)),
        tags: const <String>['Flutter', 'Mobile', 'Architecture'],
        interests: const <String>['Offline-first Apps', 'Mentoring', 'Design Systems'],
        offers: const <String>['Architecture reviews', 'Mobile mentoring'],
        seeking: const <String>['UI/UX collaborators', 'Beta testers'],
        followUpCadenceDays: 30,
        lastContactedAt: today.subtract(const Duration(days: 34)),
        isFavorite: true,
        createdAt: today.subtract(const Duration(days: 42)),
        updatedAt: today.subtract(const Duration(days: 34)),
      ),
      Contact(
        id: 'c_rohan',
        fullName: 'Rohan Mehta',
        role: 'Product Designer',
        company: 'Kite Studio',
        email: 'rohan@kitestudio.example',
        handle: '@rohan_designs',
        source: ContactSource.online,
        metContext: 'Design Systems Discord',
        metDate: today.subtract(const Duration(days: 19)),
        tags: const <String>['Design Systems', 'Mobile', 'Prototyping'],
        interests: const <String>['Offline-first Apps', 'Accessibility', 'Flutter'],
        offers: const <String>['UI/UX collaborators', 'Design critiques'],
        seeking: const <String>['Flutter mentoring', 'Side projects'],
        followUpCadenceDays: 30,
        lastContactedAt: today.subtract(const Duration(days: 6)),
        isFavorite: true,
        createdAt: today.subtract(const Duration(days: 19)),
        updatedAt: today.subtract(const Duration(days: 6)),
      ),
      Contact(
        id: 'c_priya',
        fullName: 'Priya Nair',
        role: 'Engineering Manager',
        company: 'Helios Cloud',
        email: 'priya.nair@helios.example',
        handle: '@priyanair',
        source: ContactSource.internship,
        metContext: 'Summer Backend Internship',
        metDate: today.subtract(const Duration(days: 95)),
        tags: const <String>['Backend', 'Cloud', 'Hiring'],
        interests: const <String>['Developer Tools', 'Mentoring', 'Distributed Systems'],
        offers: const <String>['Internship referrals', 'Resume feedback'],
        seeking: const <String>['Mobile engineers', 'Technical speakers'],
        followUpCadenceDays: 30,
        lastContactedAt: today.subtract(const Duration(days: 26)),
        isFavorite: false,
        createdAt: today.subtract(const Duration(days: 95)),
        updatedAt: today.subtract(const Duration(days: 26)),
      ),
      Contact(
        id: 'c_dev',
        fullName: 'Dev Kulkarni',
        role: 'Indie Founder',
        company: 'NoteCraft',
        email: 'dev@notecraft.example',
        handle: '@devkulkarni',
        source: ContactSource.event,
        metContext: 'Startup Weekend Pune',
        metDate: today.subtract(const Duration(days: 12)),
        tags: const <String>['Startups', 'Flutter', 'Productivity'],
        interests: const <String>['Offline-first Apps', 'Bootstrapping'],
        offers: const <String>['Beta testers', 'Go-to-market tips'],
        seeking: const <String>['Architecture reviews', 'Mobile engineers'],
        followUpCadenceDays: 14,
        lastContactedAt: today.subtract(const Duration(days: 3)),
        isFavorite: false,
        createdAt: today.subtract(const Duration(days: 12)),
        updatedAt: today.subtract(const Duration(days: 3)),
      ),
      Contact(
        id: 'c_meera',
        fullName: 'Meera Iyer',
        role: 'Developer Advocate',
        company: 'GraphPulse',
        email: 'meera@graphpulse.example',
        handle: '@meeraiyer',
        source: ContactSource.online,
        metContext: 'Open Source Contributors Call',
        metDate: today.subtract(const Duration(days: 28)),
        tags: const <String>['DevRel', 'Community', 'Open Source'],
        interests: const <String>['Developer Tools', 'Public Speaking'],
        offers: const <String>['Technical speakers', 'Workshop invites'],
        seeking: const <String>['Demo apps', 'Community hosts'],
        followUpCadenceDays: 60,
        lastContactedAt: today.subtract(const Duration(days: 14)),
        isFavorite: false,
        createdAt: today.subtract(const Duration(days: 28)),
        updatedAt: today.subtract(const Duration(days: 14)),
      ),
      Contact(
        id: 'c_kabir',
        fullName: 'Kabir Sharma',
        role: 'Campus Lead',
        company: 'TechSoc KPR',
        email: 'kabir@techsoc.example',
        handle: '@kabir_builds',
        source: ContactSource.other,
        metContext: 'University Alumni Panel',
        metDate: today.subtract(const Duration(days: 50)),
        tags: const <String>['Community', 'Events', 'Students'],
        interests: const <String>['Mentoring', 'Hackathons'],
        offers: const <String>['Community hosts', 'Campus event slots'],
        seeking: const <String>['Technical speakers', 'Internship referrals'],
        followUpCadenceDays: 45,
        lastContactedAt: today.subtract(const Duration(days: 11)),
        isFavorite: false,
        createdAt: today.subtract(const Duration(days: 50)),
        updatedAt: today.subtract(const Duration(days: 11)),
      ),
    ];

    final notes = <ConversationNote>[
      ConversationNote(
        id: 'n_1',
        contactId: 'c_dev',
        title: 'Offline sync tradeoffs for mobile CRMs',
        summary:
            'Compared lightweight JSON snapshots vs SQLite for personal apps. Dev offered to share beta feedback on NetworkNook.',
        channel: ConversationChannel.event,
        occurredAt: today.subtract(const Duration(days: 3)),
        createdAt: today.subtract(const Duration(days: 3)),
      ),
      ConversationNote(
        id: 'n_2',
        contactId: 'c_rohan',
        title: 'Material 3 color tokens and card density',
        summary:
            'Reviewed deep teal + warm amber contrast in dark mode. Rohan wants to collaborate on a small Flutter side project.',
        channel: ConversationChannel.video,
        occurredAt: today.subtract(const Duration(days: 6)),
        createdAt: today.subtract(const Duration(days: 6)),
      ),
      ConversationNote(
        id: 'n_3',
        contactId: 'c_kabir',
        title: 'Autumn mobile engineering workshop',
        summary:
            'Discussed hosting a hands-on Flutter session for sophomores and inviting alumni mentors.',
        channel: ConversationChannel.message,
        occurredAt: today.subtract(const Duration(days: 11)),
        createdAt: today.subtract(const Duration(days: 11)),
      ),
      ConversationNote(
        id: 'n_4',
        contactId: 'c_meera',
        title: 'Call for speakers checklist',
        summary:
            'Meera shared tips for pitching local-first case studies and offered to connect with meetup organizers.',
        channel: ConversationChannel.email,
        occurredAt: today.subtract(const Duration(days: 14)),
        createdAt: today.subtract(const Duration(days: 14)),
      ),
      ConversationNote(
        id: 'n_5',
        contactId: 'c_ananya',
        title: 'Post-meetup coffee chat',
        summary:
            'Talked about clean ChangeNotifier state patterns and testing with mock SharedPreferences.',
        channel: ConversationChannel.inPerson,
        occurredAt: today.subtract(const Duration(days: 34)),
        createdAt: today.subtract(const Duration(days: 34)),
      ),
    ];

    final reminders = <FollowUpReminder>[
      FollowUpReminder(
        id: 'r_1',
        contactId: 'c_ananya',
        title: 'Send NetworkNook architecture draft',
        note: 'Ask for feedback on LocalStorageService and intro matcher scoring.',
        dueDate: today.subtract(const Duration(days: 3)),
        createdAt: today.subtract(const Duration(days: 10)),
      ),
      FollowUpReminder(
        id: 'r_2',
        contactId: 'c_priya',
        title: 'Check in on summer internship hiring timeline',
        note: 'Share updated portfolio link and Flutter project notes.',
        dueDate: today.subtract(const Duration(days: 1)),
        createdAt: today.subtract(const Duration(days: 8)),
      ),
      FollowUpReminder(
        id: 'r_3',
        contactId: 'c_rohan',
        title: 'Share screenshot set for UI review',
        note: 'Include both light and dark Material 3 dashboard states.',
        dueDate: today,
        createdAt: today.subtract(const Duration(days: 4)),
      ),
      FollowUpReminder(
        id: 'r_4',
        contactId: 'c_dev',
        title: 'Follow up with beta build link',
        note: 'Invite Dev to test offline reminders and warm intro drafts.',
        dueDate: today.add(const Duration(days: 4)),
        createdAt: today.subtract(const Duration(days: 2)),
      ),
      FollowUpReminder(
        id: 'r_5',
        contactId: 'c_kabir',
        title: 'Confirm workshop date and speaker intro',
        note: 'Potentially introduce Meera for the developer tooling talk.',
        dueDate: today.add(const Duration(days: 9)),
        createdAt: today.subtract(const Duration(days: 5)),
      ),
      FollowUpReminder(
        id: 'r_6',
        contactId: 'c_meera',
        title: 'Thank Meera for speaker guide',
        note: 'Sent quick email recap after the open-source call.',
        dueDate: today.subtract(const Duration(days: 12)),
        isCompleted: true,
        completedAt: today.subtract(const Duration(days: 12)),
        createdAt: today.subtract(const Duration(days: 15)),
      ),
    ];

    return SeedDataBundle(
      contacts: contacts,
      notes: notes,
      reminders: reminders,
    );
  }

  List<Contact> seedContacts() => build().contacts;
}
