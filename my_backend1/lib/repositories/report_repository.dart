import 'package:my_backend1/models/report.dart';
import 'package:postgres/postgres.dart';

class ReportRepository {
  ReportRepository(this.connection);
  final Connection connection;

  Future<List<Report>> findAll(String companyId) async {
    final result = await connection.execute(
      Sql.named('''
    select id, company_id, name, email, created_at
    from report
    where company_id = @companyId
    order by created_at DESC
'''),
      parameters: {'companyId': companyId},
    );
    return result.map((row) => Report.fromRow(row.toColumnMap())).toList();
  }

  Future<Report> create(String companyId, String name, String? email,
   String content, DateTime createdAt) async {
    final result = await connection.execute(
      Sql.named('''
   insert into report (company_id, name, email)
   VALUES(@companyId, @name, @email)
   returning id, company_id, name, email
   '''),
    );
    return Report.fromRow(result.first.toColumnMap());
  }
}
