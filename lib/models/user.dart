class User {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final int points;
  final num balance;

  const User({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.points,
    this.balance = 0,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id']?.toString() ?? json['_id']?.toString() ?? '',
    fullName: json['fullName'] ?? '',
    email: json['email'] ?? '',
    phone: json['phone'] ?? '',
    points: (json['points'] ?? 0) as int,
    balance: (json['balance'] ?? 0) as num,
  );
}