import 'package:flutter/foundation.dart';

import '../models/app_settings.dart';
import '../models/contact.dart';
import '../models/conversation_note.dart';
import '../models/follow_up_reminder.dart';

class NetworkController extends ChangeNotifier {
  NetworkController();

  final List<Contact> contacts = <Contact>[];
  final List<ConversationNote> notes = <ConversationNote>[];
  final List<FollowUpReminder> reminders = <FollowUpReminder>[];
  AppSettings settings = const AppSettings();
}
