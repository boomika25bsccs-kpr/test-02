import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network_nook/app.dart';
import 'package:network_nook/services/local_storage_service.dart';
import 'package:network_nook/state/network_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('NetworkNookApp renders M1 dashboard and switches tabs',
      (tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final storage = await LocalStorageService.create();
    final controller = NetworkController(storage: storage);
    await controller.load(now: DateTime.now());

    await tester.pumpWidget(NetworkNookApp(controller: controller));
    await tester.pumpAndSettle();

    // Dashboard hero and pulse stats
    expect(find.text('Your Networking Pulse'), findsOneWidget);
    expect(find.text('Connections'), findsOneWidget);
    expect(find.text('Follow-ups Needing Attention'), findsOneWidget);

    // Bottom navigation destinations
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Contacts'), findsWidgets);
    expect(find.text('Follow-ups'), findsWidgets);
    expect(find.text('Intros'), findsOneWidget);

    // Theme cycle icon button updates controller theme preference
    await tester.tap(find.byIcon(Icons.brightness_auto_outlined));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.light_mode_outlined), findsOneWidget);

    // Navigate to Contacts tab
    await tester.tap(find.text('Contacts').last);
    await tester.pumpAndSettle();
    expect(find.text('Contacts Directory'), findsOneWidget);
  });
}
