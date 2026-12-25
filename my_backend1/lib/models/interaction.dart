class Interaction {

  Interaction({
    required this.id,
    required this.companyId,
    required this.customerId,
    required this.workerId,
    required this.content,
    required this.createdAt,
  });
  factory Interaction.fromRow(Map<String, dynamic> row) {
    return Interaction(
      id: row['id'] as String,
      companyId: row['company_id'] as String,
      workerId: row['worker_id'] as String,
      customerId: row['customer_id'] as String,
      content: row['content'] as String,
      createdAt: row['created_at'] as DateTime,
    );
  }

  final String id;
  final String companyId;
  final String customerId;
  final String workerId;
  final String content;
  final DateTime createdAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyId': companyId,
      'customerId': customerId,
      'workerId': workerId,
      'content': content,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
