class SalesManagement {
 SalesManagement{
    required this.id,
    required this.name,
    this.email,
    required this.createdAt,
    required this.products,
    required this.tasks,
    required this.list,
    required this.evaluation,
    required this.report,
    }
}

final String id;
final String name;
final String email;
final DateTime createdAt;
final String products;
final String tasks;
final String list;
final String evaluation;
final String report;

factory SalesManagement.fromRow(Map<String,dynamic> row){
  return Row(
    id: row['id'] as String,
    name: row['name'] as String,
    email: row['email'] as String,
    createdAt: row['created_at'] as DateTime,
    products: row['products'] as String,
    task: row['tasks'] as String,
    list: row['list'] as String,
    evaluation: row['evaluation'] as String,
    report: row['report'] as String,
      );
}

Map<String, dynamic> toJson(){
 return{
  'id': id,
  'name': name,
  'email': email,
  'createdAt': createdAt.toIso8601String(),  
  'products': products,
  'task': tasks,
  'list': list,
  'evaluation': evaluation,
  'report': report,
 };

}