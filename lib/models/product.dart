class Product {
  Product({
    required this.id,
    required this.companyId,
    required this.name,
    required this.createdAt,
  });

  final String id;
  final String companyId;
  final String name;
  final DateTime createdAt;

  factory Product.fromRow(Map<String, dynamic> row)  {
    return Product(
      id: row['id'] as String,
      companyId: row['company_id'] as String,
      name: row['name'] as String,
      createdAt: row['created_at'] as DateTime,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyId': companyId,
      'name': name,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

