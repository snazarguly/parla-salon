class ServiceCategory {
  final String id;
  final String name;
  final String color; // hex color or category representation
  final int count;

  const ServiceCategory({
    required this.id,
    required this.name,
    this.color = '#7c6cfa',
    this.count = 0,
  });

  factory ServiceCategory.fromJson(Map<String, dynamic> json) => ServiceCategory(
    id: json['id'] as String,
    name: json['name'] as String,
    color: json['color'] as String? ?? '#7c6cfa',
    count: json['count'] as int? ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'color': color,
    'count': count,
  };
}

class Service {
  final String id;
  final String? categoryId;
  final String name;
  final int durationMinutes;
  final double price;
  final bool isActive;
  final ServiceCategory? category;

  const Service({
    required this.id,
    this.categoryId,
    required this.name,
    required this.durationMinutes,
    required this.price,
    this.isActive = true,
    this.category,
  });

  factory Service.fromJson(Map<String, dynamic> json) => Service(
    id: json['id'] as String,
    categoryId: json['category_id'] as String?,
    name: json['name'] as String,
    durationMinutes: json['duration_minutes'] as int,
    price: (json['price'] as num).toDouble(),
    isActive: json['is_active'] as bool? ?? true,
    category: json['category'] != null
        ? ServiceCategory.fromJson(json['category'] as Map<String, dynamic>)
        : null,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'category_id': categoryId,
    'name': name,
    'duration_minutes': durationMinutes,
    'price': price,
    'is_active': isActive,
    'category': category?.toJson(),
  };
}
