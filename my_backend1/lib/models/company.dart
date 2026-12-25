class Company {

  Company({required this.id, required this.name, required this.createdAt});
  factory Company.fromRow(Map<String, dynamic> row) {
    return Company(
      id: row['id'] as String,
      name: row['name'] as String,
      createdAt: row['created_at'] as DateTime,
    );
  }

  final String id;
  final String name;
  final DateTime createdAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
