import 'package:flutter_test/flutter_test.dart';
import 'package:network_nook/state/network_controller.dart';

void main() {
  test('NetworkController initializes empty collections', () {
    final controller = NetworkController();

    expect(controller.contacts, isEmpty);
    expect(controller.notes, isEmpty);
    expect(controller.reminders, isEmpty);
  });
}
