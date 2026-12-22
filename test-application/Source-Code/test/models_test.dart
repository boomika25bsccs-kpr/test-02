import 'package:flutter_test/flutter_test.dart';
import 'package:network_nook/models/app_settings.dart';
import 'package:network_nook/models/contact.dart';
import 'package:network_nook/models/conversation_note.dart';
import 'package:network_nook/models/follow_up_reminder.dart';

void main() {
  test('model stubs instantiate with expected defaults', () {
    final now = DateTime(2026, 12, 22);
    final contact = Contact(
      id: 'c1',
      fullName: 'Ada Lovelace',
      metDate: now,
      createdAt: now,
      updatedAt: now,
    );
    final note = ConversationNote(
      id: 'n1',
      contactId: contact.id,
      title: 'Intro coffee',
      occurredAt: now,
      createdAt: now,
    );
    final reminder = FollowUpReminder(
      id: 'r1',
      contactId: contact.id,
      title: 'Send recap',
      dueDate: now,
      createdAt: now,
    );
    const settings = AppSettings();

    expect(contact.source, ContactSource.other);
    expect(note.channel, ConversationChannel.inPerson);
    expect(reminder.isCompleted, isFalse);
    expect(settings.defaultCadenceDays, 30);
  });
}
