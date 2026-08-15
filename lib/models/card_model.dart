class PaymentCard {
  final String id;
  final String brand;
  final String maskedPan;
  final String expiry;
  final String aid;
  final String applicationLabel;

  const PaymentCard({
    required this.id, required this.brand, required this.maskedPan, required this.expiry,
    required this.aid, required this.applicationLabel,
  });

  factory PaymentCard.fromJson(Map<String, dynamic> json) => PaymentCard(
    id: json['_id']?.toString() ?? json['id']?.toString() ?? '',
    brand: json['brand'] ?? 'UNKNOWN',
    maskedPan: json['maskedPan'] ?? '•••• •••• •••• ••••',
    expiry: json['expiry'] ?? '',
    aid: json['aid'] ?? '',
    applicationLabel: json['applicationLabel'] ?? '',
  );
}
