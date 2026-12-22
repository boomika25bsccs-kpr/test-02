import 'package:flutter_test/flutter_test.dart';
import 'package:network_nook/app.dart';

void main() {
  testWidgets('NetworkNookApp renders bottom navigation destinations', (tester) async {
    await tester.pumpWidget(const NetworkNookApp());

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Contacts'), findsOneWidget);
    expect(find.text('Follow-ups'), findsOneWidget);
    expect(find.text('Intros'), findsOneWidget);
  });
}
