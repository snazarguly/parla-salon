import 'client.dart';
import 'staff.dart';
import 'service.dart';

enum AppointmentStatus {
  booked,
  confirmed,
  arrived,
  started,
  completed,
  noShow,
  cancelled
}

class Appointment {
  final String id;
  final String? clientId;
  final String staffId;
  final String serviceId;
  final AppointmentStatus status;
  final DateTime startTime;
  final DateTime endTime;
  final double price;
  final String? notes;
  final bool isRecurring;
  final String? recurringFrequency;
  final String refNumber;
  final Client? client;
  final Staff? staff;
  final Service? service;

  const Appointment({
    required this.id,
    this.clientId,
    required this.staffId,
    required this.serviceId,
    required this.status,
    required this.startTime,
    required this.endTime,
    required this.price,
    this.notes,
    this.isRecurring = false,
    this.recurringFrequency,
    required this.refNumber,
    this.client,
    this.staff,
    this.service,
  });

  Appointment copyWith({
    String? id,
    String? clientId,
    String? staffId,
    String? serviceId,
    AppointmentStatus? status,
    DateTime? startTime,
    DateTime? endTime,
    double? price,
    String? notes,
    bool? isRecurring,
    String? recurringFrequency,
    String? refNumber,
    Client? client,
    Staff? staff,
    Service? service,
  }) {
    return Appointment(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      staffId: staffId ?? this.staffId,
      serviceId: serviceId ?? this.serviceId,
      status: status ?? this.status,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      price: price ?? this.price,
      notes: notes ?? this.notes,
      isRecurring: isRecurring ?? this.isRecurring,
      recurringFrequency: recurringFrequency ?? this.recurringFrequency,
      refNumber: refNumber ?? this.refNumber,
      client: client ?? this.client,
      staff: staff ?? this.staff,
      service: service ?? this.service,
    );
  }

  factory Appointment.fromJson(Map<String, dynamic> json) => Appointment(
    id: json['id'] as String,
    clientId: json['client_id'] as String?,
    staffId: json['staff_id'] as String,
    serviceId: json['service_id'] as String,
    status: AppointmentStatus.values.byName(json['status'] as String),
    startTime: DateTime.parse(json['start_time'] as String),
    endTime: DateTime.parse(json['end_time'] as String),
    price: (json['price'] as num).toDouble(),
    notes: json['notes'] as String?,
    isRecurring: json['is_recurring'] as bool? ?? false,
    recurringFrequency: json['recurring_frequency'] as String?,
    refNumber: json['ref_number'] as String? ?? '',
    client: json['client'] != null ? Client.fromJson(json['client'] as Map<String, dynamic>) : null,
    staff: json['staff'] != null ? Staff.fromJson(json['staff'] as Map<String, dynamic>) : null,
    service: json['service'] != null ? Service.fromJson(json['service'] as Map<String, dynamic>) : null,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'client_id': clientId,
    'staff_id': staffId,
    'service_id': serviceId,
    'status': status.name,
    'start_time': startTime.toIso8601String(),
    'end_time': endTime.toIso8601String(),
    'price': price,
    'notes': notes,
    'is_recurring': isRecurring,
    'recurring_frequency': recurringFrequency,
    'ref_number': refNumber,
  };
}
