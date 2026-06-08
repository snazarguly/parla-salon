enum PaymentMethod {
  cash,
  giftCard,
  installments,
  terminal,
  selfPay,
  other
}

class Payment {
  final String id;
  final String saleId;
  final PaymentMethod method;
  final double amount;
  final DateTime createdAt;

  const Payment({
    required this.id,
    required this.saleId,
    required this.method,
    required this.amount,
    required this.createdAt,
  });

  factory Payment.fromJson(Map<String, dynamic> json) => Payment(
    id: json['id'] as String,
    saleId: json['sale_id'] as String,
    method: PaymentMethod.values.byName(json['method'] as String),
    amount: (json['amount'] as num).toDouble(),
    createdAt: DateTime.parse(json['created_at'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'sale_id': saleId,
    'method': method.name,
    'amount': amount,
    'created_at': createdAt.toIso8601String(),
  };
}
