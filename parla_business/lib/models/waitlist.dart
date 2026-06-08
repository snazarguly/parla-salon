import 'client.dart';
import 'service.dart';

class WaitlistEntry {
  final String id;
  final String clientId;
  final String serviceId;
  final DateTime preferredDate;
  final String preferredTimeRange; // e.g. "Morning", "Afternoon", "Evening"
  final String? notes;
  final DateTime createdAt;
  final Client? client;
  final Service? service;

  const WaitlistEntry({
    required this.id,
    required this.clientId,
    required this.serviceId,
    required this.preferredDate,
    required this.preferredTimeRange,
    this.notes,
    required this.createdAt,
    this.client,
    this.service,
  });

  factory WaitlistEntry.fromJson(Map<String, dynamic> json) => WaitlistEntry(
    id: json['id'] as String,
    clientId: json['client_id'] as String,
    serviceId: json['service_id'] as String,
    preferredDate: DateTime.parse(json['preferred_date'] as String),
    preferredTimeRange: json['preferred_time_range'] as String? ?? 'Morning',
    notes: json['notes'] as String?,
    createdAt: DateTime.parse(json['created_at'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'client_id': clientId,
    'service_id': serviceId,
    'preferred_date': preferredDate.toIso8601String(),
    'preferred_time_range': preferredTimeRange,
    'notes': notes,
    'created_at': createdAt.toIso8601String(),
  };
}
