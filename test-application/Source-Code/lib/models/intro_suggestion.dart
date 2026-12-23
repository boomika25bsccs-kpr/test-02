import 'contact.dart';

enum IntroStatus {
  suggested,
  sent,
  dismissed;

  String get label => switch (this) {
        IntroStatus.suggested => 'Suggested',
        IntroStatus.sent => 'Sent',
        IntroStatus.dismissed => 'Dismissed',
      };

  static IntroStatus fromName(String? value) {
    return IntroStatus.values.firstWhere(
      (status) => status.name == value,
      orElse: () => IntroStatus.suggested,
    );
  }
}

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

  IntroRecord copyWith({
    String? pairKey,
    IntroStatus? status,
    String? customDraft,
    DateTime? updatedAt,
  }) {
    return IntroRecord(
      pairKey: pairKey ?? this.pairKey,
      status: status ?? this.status,
      customDraft: customDraft ?? this.customDraft,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'pairKey': pairKey,
        'status': status.name,
        'customDraft': customDraft,
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory IntroRecord.fromJson(Map<String, dynamic> json) {
    return IntroRecord(
      pairKey: json['pairKey'] as String? ?? '',
      status: IntroStatus.fromName(json['status'] as String?),
      customDraft: json['customDraft'] as String? ?? '',
      updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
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
