class Customer {
  Customer({
    required this.id,
    required this.companyId,
    required this.name,
    this.email,
    required this.createdAt,
    required this.customerName,
    required this.quantity,
    required this.contact,
  });

  final String id;
  final String companyId;
  final String name;
  final String? email;
  final DateTime createdAt;
  final String customerName;
  final int quantity;
  final String contact;


  factory Customer.fromRow(Map<String, dynamic> row) {
    return Customer(
      id: row['id'] as String,
      companyId: row['company_Id'] as String,
      name: row['name'] as String,
      email: row['email'] as String,
      createdAt: row['created_at'] as DateTime,
      customerName: row['customerName'] as String,
      quantity: row['quantity'] as int,
      contact: row['contact'] as String,
    );
  }
  Map<String, dynamic> toJson() {
    return{
      'id': id,
      'companyId': companyId,
      'name': name,
      'email': email,
      'createdAt': createdAt.toIso8601String(),   
      'customerName': customerName,
      'contact': contact,
      'quantity': quantity,};
  }
}
