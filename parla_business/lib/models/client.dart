class Client {
  final String id;
  final String name;
  final String? phone;
  final String? email;
  final String? notes;
  final String? allergyNotes;
  final List<String> tags;
  final bool isBlocked;
  final DateTime createdAt;

  const Client({
    required this.id,
    required this.name,
    this.phone,
    this.email,
    this.notes,
    this.allergyNotes,
    this.tags = const [],
    this.isBlocked = false,
    required this.createdAt,
  });

  factory Client.fromJson(Map<String, dynamic> json) => Client(
    id: json['id'] as String,
    name: json['name'] as String,
    phone: json['phone'] as String?,
    email: json['email'] as String?,
    notes: json['notes'] as String?,
    allergyNotes: json['allergy_notes'] as String?,
    tags: List<String>.from(json['tags'] ?? []),
    isBlocked: json['is_blocked'] as bool? ?? false,
    createdAt: DateTime.parse(json['created_at'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'phone': phone,
    'email': email,
    'notes': notes,
    'allergy_notes': allergyNotes,
    'tags': tags,
    'is_blocked': isBlocked,
    'created_at': createdAt.toIso8601String(),
  };
}
