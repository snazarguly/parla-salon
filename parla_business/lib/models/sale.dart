import 'payment.dart';

class Sale {
  final String id;
  final String? appointmentId;
  final String? clientId;
  final String staffId;
  final double subtotal;
  final double discount;
  final double tip;
  final double serviceCharge;
  final double tax;
  final double total;
  final String status; // 'pending', 'completed', 'cancelled'
  final int? saleNumber;
  final String? notes;
  final DateTime createdAt;
  final List<Payment> payments;

  const Sale({
    required this.id,
    this.appointmentId,
    this.clientId,
    required this.staffId,
    required this.subtotal,
    this.discount = 0,
    this.tip = 0,
    this.serviceCharge = 0,
    this.tax = 0,
    required this.total,
    this.status = 'pending',
    this.saleNumber,
    this.notes,
    required this.createdAt,
    this.payments = const [],
  });

  factory Sale.fromJson(Map<String, dynamic> json) => Sale(
    id: json['id'] as String,
    appointmentId: json['appointment_id'] as String?,
    clientId: json['client_id'] as String?,
    staffId: json['staff_id'] as String,
    subtotal: (json['subtotal'] as num).toDouble(),
    discount: (json['discount'] as num? ?? 0).toDouble(),
    tip: (json['tip'] as num? ?? 0).toDouble(),
    serviceCharge: (json['service_charge'] as num? ?? 0).toDouble(),
    tax: (json['tax'] as num? ?? 0).toDouble(),
    total: (json['total'] as num).toDouble(),
    status: json['status'] as String? ?? 'pending',
    saleNumber: json['sale_number'] as int?,
    notes: json['notes'] as String?,
    createdAt: DateTime.parse(json['created_at'] as String),
    payments: json['payments'] != null
        ? (json['payments'] as List).map((p) => Payment.fromJson(p as Map<String, dynamic>)).toList()
        : const [],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'appointment_id': appointmentId,
    'client_id': clientId,
    'staff_id': staffId,
    'subtotal': subtotal,
    'discount': discount,
    'tip': tip,
    'service_charge': serviceCharge,
    'tax': tax,
    'total': total,
    'status': status,
    'sale_number': saleNumber,
    'notes': notes,
    'created_at': createdAt.toIso8601String(),
    'payments': payments.map((p) => p.toJson()).toList(),
  };
}
