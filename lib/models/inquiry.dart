class Inquiry {
  Inquiry({
    required this.id,
    required this.companyId,
    required this.customerId,
    required this.name,
    required this.email,
    required this.content,
    required this.status,
    required this.createdAt,
  });

  final String id;
  final String companyId;
  final String? customerId;
  final String name;
  final String email;
  final String content;
  final String status;
  final DateTime createdAt;

  factory Inquiry.fromRow(Map<String, dynamic> row) {
    return Inquiry(
      id: row['id'] as String,
      companyId: row['company_id'] as String,
      customerId: row['customer_id'] as String?,
      name: row['name'] as String,
      email: row['email'] as String,
      content: row['content'] as String,
      status: row['status'] as String,
      createdAt: row['created_at'] as DateTime,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyId': companyId,
      'customerId': customerId,
      'name': name,
      'email': email,
      'content': content,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
