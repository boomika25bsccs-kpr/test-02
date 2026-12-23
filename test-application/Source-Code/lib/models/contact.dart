enum ContactSource {
  event,
  internship,
  online,
  other;

  String get label => switch (this) {
        ContactSource.event => 'Event',
        ContactSource.internship => 'Internship',
        ContactSource.online => 'Online',
        ContactSource.other => 'Other',
      };

  static ContactSource fromName(String? value) {
    return ContactSource.values.firstWhere(
      (source) => source.name == value,
      orElse: () => ContactSource.other,
    );
  }
}

class Contact {
  const Contact({
    required this.id,
    required this.fullName,
    this.role = '',
    this.company = '',
    this.email = '',
    this.phone = '',
    this.handle = '',
    this.source = ContactSource.other,
    this.metContext = '',
    required this.metDate,
    this.tags = const <String>[],
    this.interests = const <String>[],
    this.offers = const <String>[],
    this.seeking = const <String>[],
    this.followUpCadenceDays = 30,
    this.lastContactedAt,
    this.isFavorite = false,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String fullName;
  final String role;
  final String company;
  final String email;
  final String phone;
  final String handle;
  final ContactSource source;
  final String metContext;
  final DateTime metDate;
  final List<String> tags;
  final List<String> interests;
  final List<String> offers;
  final List<String> seeking;
  final int followUpCadenceDays;
  final DateTime? lastContactedAt;
  final bool isFavorite;
  final DateTime createdAt;
  final DateTime updatedAt;

  String get headline {
    if (role.isNotEmpty && company.isNotEmpty) return '$role · $company';
    if (role.isNotEmpty) return role;
    if (company.isNotEmpty) return company;
    return metContext.isNotEmpty ? metContext : source.label;
  }

  Contact copyWith({
    String? id,
    String? fullName,
    String? role,
    String? company,
    String? email,
    String? phone,
    String? handle,
    ContactSource? source,
    String? metContext,
    DateTime? metDate,
    List<String>? tags,
    List<String>? interests,
    List<String>? offers,
    List<String>? seeking,
    int? followUpCadenceDays,
    DateTime? lastContactedAt,
    bool clearLastContactedAt = false,
    bool? isFavorite,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Contact(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      role: role ?? this.role,
      company: company ?? this.company,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      handle: handle ?? this.handle,
      source: source ?? this.source,
      metContext: metContext ?? this.metContext,
      metDate: metDate ?? this.metDate,
      tags: tags ?? this.tags,
      interests: interests ?? this.interests,
      offers: offers ?? this.offers,
      seeking: seeking ?? this.seeking,
      followUpCadenceDays: followUpCadenceDays ?? this.followUpCadenceDays,
      lastContactedAt: clearLastContactedAt
          ? null
          : (lastContactedAt ?? this.lastContactedAt),
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'fullName': fullName,
        'role': role,
        'company': company,
        'email': email,
        'phone': phone,
        'handle': handle,
        'source': source.name,
        'metContext': metContext,
        'metDate': metDate.toIso8601String(),
        'tags': tags,
        'interests': interests,
        'offers': offers,
        'seeking': seeking,
        'followUpCadenceDays': followUpCadenceDays,
        'lastContactedAt': lastContactedAt?.toIso8601String(),
        'isFavorite': isFavorite,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory Contact.fromJson(Map<String, dynamic> json) {
    final now = DateTime.now();
    return Contact(
      id: json['id'] as String? ?? '',
      fullName: json['fullName'] as String? ?? '',
      role: json['role'] as String? ?? '',
      company: json['company'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      handle: json['handle'] as String? ?? '',
      source: ContactSource.fromName(json['source'] as String?),
      metContext: json['metContext'] as String? ?? '',
      metDate: _parseDate(json['metDate']) ?? now,
      tags: _parseStringList(json['tags']),
      interests: _parseStringList(json['interests']),
      offers: _parseStringList(json['offers']),
      seeking: _parseStringList(json['seeking']),
      followUpCadenceDays: (json['followUpCadenceDays'] as num?)?.toInt() ?? 30,
      lastContactedAt: _parseDate(json['lastContactedAt']),
      isFavorite: json['isFavorite'] as bool? ?? false,
      createdAt: _parseDate(json['createdAt']) ?? now,
      updatedAt: _parseDate(json['updatedAt']) ?? now,
    );
  }

  static List<String> _parseStringList(dynamic raw) {
    if (raw is List) {
      return raw.map((item) => item.toString()).where((s) => s.isNotEmpty).toList();
    }
    return const <String>[];
  }

  static DateTime? _parseDate(dynamic raw) {
    if (raw is String && raw.isNotEmpty) {
      return DateTime.tryParse(raw);
    }
    return null;
  }
}
