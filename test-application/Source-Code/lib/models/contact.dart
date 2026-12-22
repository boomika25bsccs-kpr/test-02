enum ContactSource { event, internship, online, other }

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
}
