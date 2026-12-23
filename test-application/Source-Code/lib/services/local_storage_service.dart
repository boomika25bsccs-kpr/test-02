import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_settings.dart';
import '../models/contact.dart';
import '../models/conversation_note.dart';
import '../models/follow_up_reminder.dart';
import '../models/intro_suggestion.dart';

class LocalStorageService {
  LocalStorageService(this._prefs);

  final SharedPreferences _prefs;

  static const String keyPrefix = 'network_nook_v1_';
  static const String _contactsKey = '${keyPrefix}contacts';
  static const String _notesKey = '${keyPrefix}notes';
  static const String _remindersKey = '${keyPrefix}reminders';
  static const String _introRecordsKey = '${keyPrefix}intro_records';
  static const String _settingsKey = '${keyPrefix}settings';

  static Future<LocalStorageService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return LocalStorageService(prefs);
  }

  List<Contact> loadContacts() => _decodeList(_contactsKey, Contact.fromJson);

  Future<void> saveContacts(List<Contact> contacts) =>
      _encodeList(_contactsKey, contacts.map((c) => c.toJson()).toList());

  List<ConversationNote> loadNotes() =>
      _decodeList(_notesKey, ConversationNote.fromJson);

  Future<void> saveNotes(List<ConversationNote> notes) =>
      _encodeList(_notesKey, notes.map((n) => n.toJson()).toList());

  List<FollowUpReminder> loadReminders() =>
      _decodeList(_remindersKey, FollowUpReminder.fromJson);

  Future<void> saveReminders(List<FollowUpReminder> reminders) =>
      _encodeList(_remindersKey, reminders.map((r) => r.toJson()).toList());

  List<IntroRecord> loadIntroRecords() =>
      _decodeList(_introRecordsKey, IntroRecord.fromJson);

  Future<void> saveIntroRecords(List<IntroRecord> records) =>
      _encodeList(_introRecordsKey, records.map((r) => r.toJson()).toList());

  AppSettings loadSettings() {
    final raw = _prefs.getString(_settingsKey);
    if (raw == null || raw.isEmpty) return const AppSettings();
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return AppSettings.fromJson(decoded);
      }
    } catch (_) {
      // Fall back to default settings if stored JSON is corrupted.
    }
    return const AppSettings();
  }

  Future<void> saveSettings(AppSettings settings) async {
    await _prefs.setString(_settingsKey, jsonEncode(settings.toJson()));
  }

  String exportAllAsJson() {
    final payload = <String, dynamic>{
      'version': 1,
      'exportedAt': DateTime.now().toIso8601String(),
      'settings': loadSettings().toJson(),
      'contacts': loadContacts().map((c) => c.toJson()).toList(),
      'notes': loadNotes().map((n) => n.toJson()).toList(),
      'reminders': loadReminders().map((r) => r.toJson()).toList(),
      'introRecords': loadIntroRecords().map((r) => r.toJson()).toList(),
    };
    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  Future<void> clearAll() async {
    await Future.wait(<Future<bool>>[
      _prefs.remove(_contactsKey),
      _prefs.remove(_notesKey),
      _prefs.remove(_remindersKey),
      _prefs.remove(_introRecordsKey),
      _prefs.remove(_settingsKey),
    ]);
  }

  List<T> _decodeList<T>(
    String key,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    final raw = _prefs.getString(key);
    if (raw == null || raw.isEmpty) return <T>[];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded
            .whereType<Map<String, dynamic>>()
            .map(fromJson)
            .toList();
      }
    } catch (_) {
      // Ignore malformed stored records and recover gracefully.
    }
    return <T>[];
  }

  Future<void> _encodeList(String key, List<Map<String, dynamic>> items) async {
    await _prefs.setString(key, jsonEncode(items));
  }
}
