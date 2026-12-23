import '../models/contact.dart';
import '../models/intro_suggestion.dart';

class IntroMatcherService {
  const IntroMatcherService();

  static String pairKeyFor(String idA, String idB) {
    final ids = <String>[idA, idB]..sort();
    return '${ids[0]}::${ids[1]}';
  }

  List<IntroSuggestion> suggest(List<Contact> contacts) {
    final suggestions = <IntroSuggestion>[];

    for (var i = 0; i < contacts.length; i++) {
      for (var j = i + 1; j < contacts.length; j++) {
        final a = contacts[i];
        final b = contacts[j];
        final match = _scorePair(a, b);
        if (match.score >= 2) {
          suggestions.add(match);
        }
      }
    }

    suggestions.sort((x, y) {
      final byScore = y.score.compareTo(x.score);
      if (byScore != 0) return byScore;
      return x.pairKey.compareTo(y.pairKey);
    });
    return suggestions;
  }

  IntroSuggestion _scorePair(Contact a, Contact b) {
    var score = 0;
    final reasons = <String>[];

    final sharedTags = _overlap(a.tags, b.tags);
    if (sharedTags.isNotEmpty) {
      score += sharedTags.length * 2;
      reasons.add('Shared tags: ${sharedTags.join(', ')}');
    }

    final sharedInterests = _overlap(a.interests, b.interests);
    if (sharedInterests.isNotEmpty) {
      score += sharedInterests.length * 2;
      reasons.add('Shared interests: ${sharedInterests.join(', ')}');
    }

    final aHelpsB = _overlap(a.offers, b.seeking);
    if (aHelpsB.isNotEmpty) {
      score += aHelpsB.length * 4;
      reasons.add('${_firstName(a.fullName)} offers ${aHelpsB.join(', ')}');
    }

    final bHelpsA = _overlap(b.offers, a.seeking);
    if (bHelpsA.isNotEmpty) {
      score += bHelpsA.length * 4;
      reasons.add('${_firstName(b.fullName)} offers ${bHelpsA.join(', ')}');
    }

    if (a.metContext.isNotEmpty &&
        a.metContext.toLowerCase() == b.metContext.toLowerCase()) {
      score += 1;
      reasons.add('Both connected via ${a.metContext}');
    } else if (a.source != b.source && score > 0) {
      score += 1;
      reasons.add('Bridges ${a.source.label} and ${b.source.label} circles');
    }

    final pairKey = pairKeyFor(a.id, b.id);
    final draft = _buildDraft(a, b, reasons);

    return IntroSuggestion(
      pairKey: pairKey,
      contactA: a,
      contactB: b,
      score: score,
      reasons: reasons,
      defaultDraft: draft,
    );
  }

  List<String> _overlap(List<String> first, List<String> second) {
    final lowerSecond = second.map((e) => e.trim().toLowerCase()).toSet();
    final hits = <String>[];
    final seen = <String>{};
    for (final item in first) {
      final cleaned = item.trim();
      final key = cleaned.toLowerCase();
      if (cleaned.isNotEmpty && lowerSecond.contains(key) && seen.add(key)) {
        hits.add(cleaned);
      }
    }
    return hits;
  }

  String _firstName(String fullName) {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    return parts.isNotEmpty && parts.first.isNotEmpty ? parts.first : fullName;
  }

  String _buildDraft(Contact a, Contact b, List<String> reasons) {
    final firstA = _firstName(a.fullName);
    final firstB = _firstName(b.fullName);
    final reasonLine = reasons.isNotEmpty
        ? reasons.first
        : 'you both work on complementary problems';
    return 'Hi $firstA and $firstB — wanted to connect you two! '
        'I thought of this intro because $reasonLine. '
        '$firstA, meet $firstB (${b.headline}); '
        '$firstB, meet $firstA (${a.headline}). '
        'Hope you have a great conversation!';
  }
}
