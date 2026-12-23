import 'package:flutter/widgets.dart';

import '../core/utils/date_utils.dart';
import '../models/app_settings.dart';
import '../models/contact.dart';
import '../models/conversation_note.dart';
import '../models/follow_up_reminder.dart';
import '../models/intro_suggestion.dart';
import '../services/intro_matcher_service.dart';
import '../services/local_storage_service.dart';
import '../services/seed_data_service.dart';
import '../widgets/health_indicator.dart';

class NetworkController extends ChangeNotifier {
  NetworkController({
    LocalStorageService? storage,
    SeedDataService? seedData,
    IntroMatcherService? introMatcher,
  })  : _storage = storage,
        _seedData = seedData ?? const SeedDataService(),
        _introMatcher = introMatcher ?? const IntroMatcherService();

  final LocalStorageService? _storage;
  final SeedDataService _seedData;
  final IntroMatcherService _introMatcher;

  List<Contact> _contacts = <Contact>[];
  List<ConversationNote> _notes = <ConversationNote>[];
  List<FollowUpReminder> _reminders = <FollowUpReminder>[];
  List<IntroRecord> _introRecords = <IntroRecord>[];
  AppSettings _settings = const AppSettings();
  bool _isLoaded = false;

  List<Contact> get contacts => List<Contact>.unmodifiable(_contacts);
  List<ConversationNote> get notes => List<ConversationNote>.unmodifiable(_notes);
  List<FollowUpReminder> get reminders =>
      List<FollowUpReminder>.unmodifiable(_reminders);
  List<IntroRecord> get introRecords =>
      List<IntroRecord>.unmodifiable(_introRecords);
  AppSettings get settings => _settings;
  bool get isLoaded => _isLoaded;

  Future<void> load({DateTime? now}) async {
    final storage = _storage;
    if (storage == null) {
      _isLoaded = true;
      notifyListeners();
      return;
    }

    _settings = storage.loadSettings();
    _contacts = storage.loadContacts();
    _notes = storage.loadNotes();
    _reminders = storage.loadReminders();
    _introRecords = storage.loadIntroRecords();

    if (!_settings.hasSeeded) {
      final bundle = _seedData.build(now: now);
      _contacts = List<Contact>.from(bundle.contacts);
      _notes = List<ConversationNote>.from(bundle.notes);
      _reminders = List<FollowUpReminder>.from(bundle.reminders);
      _settings = _settings.copyWith(hasSeeded: true);
      await Future.wait(<Future<void>>[
        storage.saveContacts(_contacts),
        storage.saveNotes(_notes),
        storage.saveReminders(_reminders),
        storage.saveSettings(_settings),
      ]);
    }

    _isLoaded = true;
    notifyListeners();
  }

  Contact? contactById(String id) {
    for (final contact in _contacts) {
      if (contact.id == id) return contact;
    }
    return null;
  }

  RelationshipHealth healthFor(Contact contact, {DateTime? now}) {
    return NetworkDateUtils.relationshipHealth(
      lastContactedAt: contact.lastContactedAt,
      metDate: contact.metDate,
      cadenceDays: contact.followUpCadenceDays,
      now: now,
    );
  }

  List<FollowUpReminder> overdueReminders({DateTime? now}) {
    return _reminders
        .where((r) => !r.isCompleted && NetworkDateUtils.isOverdue(r.dueDate, now: now))
        .toList()
      ..sort((a, b) => a.dueDate.compareTo(b.dueDate));
  }

  List<FollowUpReminder> dueTodayReminders({DateTime? now}) {
    return _reminders
        .where((r) => !r.isCompleted && NetworkDateUtils.isDueToday(r.dueDate, now: now))
        .toList()
      ..sort((a, b) => a.dueDate.compareTo(b.dueDate));
  }

  List<FollowUpReminder> attentionReminders({DateTime? now}) {
    return <FollowUpReminder>[
      ...overdueReminders(now: now),
      ...dueTodayReminders(now: now),
    ];
  }

  int overdueCount({DateTime? now}) => overdueReminders(now: now).length;

  int dueTodayCount({DateTime? now}) => dueTodayReminders(now: now).length;

  int activeDueBadgeCount({DateTime? now}) =>
      overdueCount(now: now) + dueTodayCount(now: now);

  List<ConversationNote> get recentNotes {
    final sorted = List<ConversationNote>.from(_notes)
      ..sort((a, b) => b.occurredAt.compareTo(a.occurredAt));
    return sorted;
  }

  List<IntroSuggestion> get introSuggestions {
    final all = _introMatcher.suggest(_contacts);
    final dismissedKeys = _introRecords
        .where((r) => r.status == IntroStatus.dismissed)
        .map((r) => r.pairKey)
        .toSet();
    return all.where((s) => !dismissedKeys.contains(s.pairKey)).toList();
  }

  IntroSuggestion? get featuredIntro {
    final suggestions = introSuggestions;
    return suggestions.isEmpty ? null : suggestions.first;
  }

  Future<void> setThemeMode(AppThemePreference preference) async {
    _settings = _settings.copyWith(themeMode: preference);
    notifyListeners();
    await _storage?.saveSettings(_settings);
  }

  Future<void> cycleThemeMode() async {
    final next = switch (_settings.themeMode) {
      AppThemePreference.system => AppThemePreference.light,
      AppThemePreference.light => AppThemePreference.dark,
      AppThemePreference.dark => AppThemePreference.system,
    };
    await setThemeMode(next);
  }

  Future<void> toggleReminderComplete(String reminderId, {DateTime? now}) async {
    final index = _reminders.indexWhere((r) => r.id == reminderId);
    if (index == -1) return;
    final current = _reminders[index];
    final nextCompleted = !current.isCompleted;
    _reminders[index] = current.copyWith(
      isCompleted: nextCompleted,
      completedAt: nextCompleted ? (now ?? DateTime.now()) : null,
      clearCompletedAt: !nextCompleted,
    );
    notifyListeners();
    await _storage?.saveReminders(_reminders);
  }

  Future<void> snoozeReminder(String reminderId, int days, {DateTime? now}) async {
    final index = _reminders.indexWhere((r) => r.id == reminderId);
    if (index == -1) return;
    final base = NetworkDateUtils.dateOnly(now ?? DateTime.now());
    _reminders[index] = _reminders[index].copyWith(
      dueDate: base.add(Duration(days: days)),
      isCompleted: false,
      clearCompletedAt: true,
    );
    notifyListeners();
    await _storage?.saveReminders(_reminders);
  }

  Future<void> toggleFavorite(String contactId) async {
    final index = _contacts.indexWhere((c) => c.id == contactId);
    if (index == -1) return;
    final current = _contacts[index];
    _contacts[index] = current.copyWith(
      isFavorite: !current.isFavorite,
      updatedAt: DateTime.now(),
    );
    notifyListeners();
    await _storage?.saveContacts(_contacts);
  }
}

class NetworkScope extends InheritedNotifier<NetworkController> {
  const NetworkScope({
    super.key,
    required NetworkController controller,
    required super.child,
  }) : super(notifier: controller);

  static NetworkController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<NetworkScope>();
    assert(scope != null, 'NetworkScope not found in widget tree.');
    return scope!.notifier!;
  }
}
