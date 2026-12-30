import 'package:my_backend1/models/company.dart';
import 'package:postgres/postgres.dart';

class CompanyRepository {
  CompanyRepository(this.connection);
  final Connection connection;

  Future<Company?> findById(String id) async {
    final result = await connection.execute(
      Sql.named('''
      select id, name, created_at
      from company
      where id = @id
'''),
      parameters: {'id': id},
    );
    if (result.isEmpty) return null;
    return Company.fromRow(result.first.toColumnMap());
  }

  Future<Company> create(String name, String trimmedName) async {
    final result = await connection.execute(
      Sql.named('''
        INSERT INTO company (name)
        VALUES (@name)
        RETURNING id, name, created_at
'''),
      parameters: {'name': name},
    );
    return Company.fromRow(result.first.toColumnMap());
  }

  Future<dynamic> findAll(String companyId) async {}
}
