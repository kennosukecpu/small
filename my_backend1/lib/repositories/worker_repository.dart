import 'package:my_backend1/models/worker.dart';
import 'package:postgres/postgres.dart';

class WorkerRepository {
  WorkerRepository(this.connection);
  final Connection connection;

  Future<List<Worker>> findAll(String companyId) async {
    final result = await connection.execute(
      Sql.named('''
      Select id, company_id, name, email, created_at
      from worker
      where company_id = @companyId
      order by name
'''),
      parameters: {'companyId': companyId},
    );
    return result.map((row) => Worker.fromRow(row.toColumnMap())).toList();
  }

  Future<Worker> create(String companyId, String name, String email) async {
    final result = await connection.execute(
      Sql.named('''
       insert into worker (company_id, name, email)
       values (@companyId, @name, @email)
       returning id, company_id, name, email, created_at
'''),
      parameters: {'companyId': companyId, 'name': name, 'email': email},
    );
    return Worker.fromRow(result.first.toColumnMap());
  }

  Future<Worker?> findById(String companyId, String id) async {
    final result = await connection.execute(
      Sql.named('''
      select id, comapany_id, name, email, created_at
      from worker
      where id = @id AND company_id = @companyId
'''),
      parameters: {'id': id, 'companyId': companyId},
    );
    if (result.isEmpty) return null;
    return Worker.fromRow(result.first.toColumnMap());
  }
}
