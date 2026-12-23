import 'package:flutter_test/flutter_test.dart';
import 'package:network_nook/models/contact.dart';
import 'package:network_nook/services/intro_matcher_service.dart';

void main() {
  const matcher = IntroMatcherService();
  final now = DateTime(2026, 12, 22);

  test('pairKeyFor is order independent', () {
    expect(
      IntroMatcherService.pairKeyFor('b', 'a'),
      IntroMatcherService.pairKeyFor('a', 'b'),
    );
  });

  test('scores complementary offers/seeking higher than tag overlap alone', () {
    final alice = Contact(
      id: 'a',
      fullName: 'Alice Rao',
      source: ContactSource.event,
      metDate: now,
      tags: const <String>['Flutter'],
      offers: const <String>['Mentoring'],
      createdAt: now,
      updatedAt: now,
    );
    final bob = Contact(
      id: 'b',
      fullName: 'Bob Mehta',
      source: ContactSource.online,
      metDate: now,
      seeking: const <String>['Mentoring'],
      createdAt: now,
      updatedAt: now,
    );
    final cara = Contact(
      id: 'c',
      fullName: 'Cara Nair',
      source: ContactSource.event,
      metDate: now,
      tags: const <String>['Flutter'],
      createdAt: now,
      updatedAt: now,
    );

    final suggestions = matcher.suggest(<Contact>[alice, bob, cara]);
    expect(suggestions.length, 2);
    expect(suggestions.first.pairKey, 'a::b');
    expect(suggestions.first.score, 5); // +4 offer/seeking, +1 diverse source
    expect(suggestions.last.pairKey, 'a::c');
    expect(suggestions.last.score, 2); // +2 shared tag
    expect(suggestions.first.defaultDraft, contains('Alice'));
    expect(suggestions.first.defaultDraft, contains('Bob'));
  });
}
