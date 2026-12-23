import 'package:flutter_test/flutter_test.dart';
import 'package:network_nook/models/app_settings.dart';
import 'package:network_nook/models/contact.dart';
import 'package:network_nook/models/conversation_note.dart';
import 'package:network_nook/models/follow_up_reminder.dart';
import 'package:network_nook/models/intro_suggestion.dart';

void main() {
  final baseDate = DateTime(2026, 12, 22, 10, 30);

  test('Contact round-trips through JSON', () {
    final original = Contact(
      id: 'c1',
      fullName: 'Ada Lovelace',
      role: 'Software Architect',
      company: 'Analytical Engines',
      email: 'ada@example.com',
      phone: '+91-90000-00000',
      handle: '@ada',
      source: ContactSource.event,
      metContext: 'Flutter Meetup',
      metDate: baseDate,
      tags: const <String>['Flutter', 'Algorithms'],
      interests: const <String>['Math', 'Compilers'],
      offers: const <String>['Mentoring'],
      seeking: const <String>['Beta testers'],
      followUpCadenceDays: 14,
      lastContactedAt: baseDate,
      isFavorite: true,
      createdAt: baseDate,
      updatedAt: baseDate,
    );

    final decoded = Contact.fromJson(original.toJson());
    expect(decoded.id, original.id);
    expect(decoded.fullName, original.fullName);
    expect(decoded.source, ContactSource.event);
    expect(decoded.tags, original.tags);
    expect(decoded.offers, original.offers);
    expect(decoded.seeking, original.seeking);
    expect(decoded.followUpCadenceDays, 14);
    expect(decoded.isFavorite, isTrue);
    expect(decoded.lastContactedAt, baseDate);
  });

  test('ConversationNote round-trips through JSON', () {
    final original = ConversationNote(
      id: 'n1',
      contactId: 'c1',
      title: 'Intro coffee',
      summary: 'Discussed offline-first CRM architecture.',
      channel: ConversationChannel.video,
      occurredAt: baseDate,
      createdAt: baseDate,
    );

    final decoded = ConversationNote.fromJson(original.toJson());
    expect(decoded.id, original.id);
    expect(decoded.contactId, original.contactId);
    expect(decoded.channel, ConversationChannel.video);
    expect(decoded.summary, original.summary);
    expect(decoded.occurredAt, baseDate);
  });

  test('FollowUpReminder round-trips through JSON', () {
    final original = FollowUpReminder(
      id: 'r1',
      contactId: 'c1',
      title: 'Send recap',
      note: 'Include architecture sketch',
      dueDate: baseDate,
      isCompleted: true,
      completedAt: baseDate,
      createdAt: baseDate,
    );

    final decoded = FollowUpReminder.fromJson(original.toJson());
    expect(decoded.id, original.id);
    expect(decoded.isCompleted, isTrue);
    expect(decoded.completedAt, baseDate);
    expect(decoded.dueDate, baseDate);
  });

  test('IntroRecord and AppSettings round-trip through JSON', () {
    final record = IntroRecord(
      pairKey: 'a::b',
      status: IntroStatus.sent,
      customDraft: 'Hello both!',
      updatedAt: baseDate,
    );
    final decodedRecord = IntroRecord.fromJson(record.toJson());
    expect(decodedRecord.pairKey, 'a::b');
    expect(decodedRecord.status, IntroStatus.sent);
    expect(decodedRecord.customDraft, 'Hello both!');

    const settings = AppSettings(
      themeMode: AppThemePreference.dark,
      defaultCadenceDays: 60,
      hasSeeded: true,
    );
    final decodedSettings = AppSettings.fromJson(settings.toJson());
    expect(decodedSettings.themeMode, AppThemePreference.dark);
    expect(decodedSettings.defaultCadenceDays, 60);
    expect(decodedSettings.hasSeeded, isTrue);
  });
}
