import 'package:flutter_test/flutter_test.dart';
import 'package:network_nook/services/intro_matcher_service.dart';

void main() {
  test('pairKeyFor is order independent', () {
    expect(
      IntroMatcherService.pairKeyFor('b', 'a'),
      IntroMatcherService.pairKeyFor('a', 'b'),
    );
  });
}
