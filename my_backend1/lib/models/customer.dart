class Customer {

  Customer({
    required this.id,
    required this.companyId,
    required this.name,
    required this.createdAt, this.email,
  });
  factory Customer.fromRow(Map<String, dynamic> row) {
    return Customer(
      id: row['id'] as String,
      companyId: row['company_id'] as String,
      name: row['name'] as String,
      email: row['email'] as String?,
      createdAt: row['created_at'] as DateTime,
    );
  }

  final String id;
  final String companyId;
  final String name;
  final String? email;
  final DateTime createdAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyId': companyId,
      'name': name,
      'email': email,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
