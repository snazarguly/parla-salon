class Staff {
  final String id;
  final String name;
  final String role;
  final String color; // hex color e.g., '#7c6cfa'
  final String? phone;
  final String? email;
  final bool isActive;

  const Staff({
    required this.id,
    required this.name,
    this.role = 'staff',
    this.color = '#7c6cfa',
    this.phone,
    this.email,
    this.isActive = true,
  });

  factory Staff.fromJson(Map<String, dynamic> json) => Staff(
    id: json['id'] as String,
    name: json['name'] as String,
    role: json['role'] as String? ?? 'staff',
    color: json['color'] as String? ?? '#7c6cfa',
    phone: json['phone'] as String?,
    email: json['email'] as String?,
    isActive: json['is_active'] as bool? ?? true,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'role': role,
    'color': color,
    'phone': phone,
    'email': email,
    'is_active': isActive,
  };
}
