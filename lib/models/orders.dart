class Orders {
  Orders({
    required this.id,
    required this.companyId,
    required this.customerId,
    required this.productId,
    required this.quantity,
    required this.status,
    required this.orderedAt,
    required this.createdAt,
  });

  final String id;
  final String companyId;
  final String customerId;
  final String productId;
  final int quantity;
  final String status;
  final DateTime orderedAt;
  final DateTime createdAt;

  factory Orders.fromRow(Map<String, dynamic> row) {
    return Orders(
      id: row['id'] as String,
      companyId: row['company_id'] as String,
      customerId: row['customer_id'] as String,
      productId: row['product_id'] as String,
      quantity: row['quantity'] as int,
      status: row['status'] as String,
      orderedAt: row['ordered_at'] as DateTime,
      createdAt: row['created_at'] as DateTime,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyId': companyId,
      'customerId': customerId,
      'productId': productId,
      'quantity': quantity,
      'status': status,
      'orderedAt': orderedAt.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
