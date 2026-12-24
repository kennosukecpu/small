class Worker {
  Worker({
    required this.id,
    required this.companyId,
    required this.name,
    required this.email,
    required this.createdAt,
  });

  final String id;
  final String companyId;
  final String name;
  final String email;
  final DateTime createdAt;

  factory Worker.fromRow(Map<String, dynamic> row) {
    return Worker(
      id: row['id'] as String,
      companyId: row['company_id'] as String,
      name: row['name'] as String,
      email: row['email'] as String,
      createdAt: row['created_at'] as DateTime, 
    );
  }
  Map<String, dynamic> toJson() {
    return{
      'id': id,
      'companyId': companyId, 
      'name': name,
      'createdAt': createdAt.toIso8601String(),   
      'email': email,
  };
  }
}
