import 'package:flutter_test/flutter_test.dart';
import 'package:network_nook/models/app_settings.dart';
import 'package:network_nook/services/local_storage_service.dart';
import 'package:network_nook/state/network_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('NetworkController seeds on first launch and persists updates', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final storage = await LocalStorageService.create();
    final now = DateTime(2026, 12, 22);

    final controller = NetworkController(storage: storage);
    await controller.load(now: now);

    expect(controller.contacts, isNotEmpty);
    expect(controller.notes, isNotEmpty);
    expect(controller.reminders, isNotEmpty);
    expect(controller.settings.hasSeeded, isTrue);
    expect(controller.overdueCount(now: now), 2);
    expect(controller.dueTodayCount(now: now), 1);
    expect(controller.activeDueBadgeCount(now: now), 3);

    final overdueId = controller.overdueReminders(now: now).first.id;
    await controller.toggleReminderComplete(overdueId, now: now);
    expect(controller.overdueCount(now: now), 1);

    await controller.setThemeMode(AppThemePreference.dark);

    // Reload from mock storage to verify persistence across restarts.
    final reloaded = NetworkController(storage: storage);
    await reloaded.load(now: now);
    expect(reloaded.overdueCount(now: now), 1);
    expect(reloaded.settings.themeMode, AppThemePreference.dark);
  });

  test('NetworkController snooze moves reminder forward', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final storage = await LocalStorageService.create();
    final now = DateTime(2026, 12, 22);

    final controller = NetworkController(storage: storage);
    await controller.load(now: now);

    final targetId = controller.overdueReminders(now: now).first.id;
    await controller.snoozeReminder(targetId, 3, now: now);
    expect(controller.overdueCount(now: now), 1);
  });
}
