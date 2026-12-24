class Task {
  Task({
    required this.id,
    required this.companyId,
    required this.workerId,
    required this.customerId,
    required this.title,
    required this.dueDate,
    required this.progress,
    required this.createdAt,
  });

  final String id;
  final String companyId;
  final String customerId;
  final String workerId;
  final String title;
  final DateTime dueDate;
  final int progress;
  final DateTime createdAt;

  factory Task.fromRow(Map<String, dynamic> row){
    return Task(
      id: row['id'] as String,
      companyId: row['company_id'] as String,
      customerId: row['customer_id'] as String,
      workerId: row['worker_id'] as String,
      title: row['title'] as String,
      dueDate: row['due_date'] as DateTime,
      progress: row['progress'] as int,
      createdAt: row['created_at'] as DateTime,
    );
  }

  Map<String, dynamic> toJson(){
    return {
      'id': id,
      'companyId': companyId,
      'workerId': workerId,
      'customerId': customerId,
      'title': title,
      'dueDate': dueDate.toIso8601String(),
      'progress': progress,
      'createdAt': createdAt.toIso8601String(), 
         };
  }
}
