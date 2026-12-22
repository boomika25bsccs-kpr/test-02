import 'contact.dart';

enum IntroStatus { suggested, sent, dismissed }

class IntroRecord {
  const IntroRecord({
    required this.pairKey,
    this.status = IntroStatus.suggested,
    this.customDraft = '',
    required this.updatedAt,
  });

  final String pairKey;
  final IntroStatus status;
  final String customDraft;
  final DateTime updatedAt;
}

class IntroSuggestion {
  const IntroSuggestion({
    required this.pairKey,
    required this.contactA,
    required this.contactB,
    required this.score,
    this.reasons = const <String>[],
    this.defaultDraft = '',
  });

  final String pairKey;
  final Contact contactA;
  final Contact contactB;
  final int score;
  final List<String> reasons;
  final String defaultDraft;
}
