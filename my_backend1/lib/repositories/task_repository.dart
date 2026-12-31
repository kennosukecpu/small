import 'package:my_backend1/models/task.dart';
import 'package:postgres/postgres.dart';

class TaskRepository {
  TaskRepository(this._conn);

  final Connection _conn;

  Future<List<Task>> findAll(String companyId) async {
    final result = await _conn.execute(
      Sql.named('''
      SELECT id, company_id, worker_id, customer_id, title, due_date, progress, created_at 
      FROM task 
      WHERE company_id = @companyId  
      ORDER BY created_at DESC
      '''),
      parameters: {'companyId': companyId},
    );
    return result.map((row) => Task.fromRow(row.toColumnMap())).toList();
  }

  Future<Task> create(
    String companyId,
    String workerId,
    String customerId,
    String title,
    DateTime dueDate,
    int progress
  ) async {
    final result = await _conn.execute(
      Sql.named(
        '''
INSERT INTO task (company_id, worker_id, customer_id, dueDate, title, progress)
        VALUES (@companyId, @workerId,@customerId,@title, @dueDate,@progress)
         RETURNING id, company_id,worker_id,customer_id, title, due_date, progress,created_at 
         ''',
      ),
      parameters: {
        'companyId': companyId,
        'workerId': workerId,
        'customerId': customerId,
        'title': title,
        'dueDate': dueDate,
        'progress': progress,
      },
    );
    return Task.fromRow(result.first.toColumnMap());
  }
}
