import 'package:my_backend1/models/interaction.dart';
import 'package:postgres/postgres.dart';

class InteractionRepository {
  InteractionRepository(this.connection);
  final Connection connection;

  Future<List<Interaction>> findByCustomer(
    String companyId,
    String customerId,
  ) async {
    final result = await connection.execute(
      Sql.named('''
     select id, company_id,customer_id, worker_id, content, created_at
     from interaction
     where company_id = @companyId and customer_id = @customerId
     order by created_at desc
'''),
      parameters: {'companyId': companyId, 'customerId': customerId},
    );
    return result.map((row) => Interaction.fromRow(row.toColumnMap())).toList();
  }

  Future<Interaction> create(
    String companyId,
    String customerId,
    String workerId,
    String content,
  ) async {
    final result = await connection.execute(
      Sql.named('''
      insert into interaction (company_id, customer_id, worker_id, content)
      values (@companyId, @customerId, @workerId, @content)
      returning id, company_id,customer_id, worker_id, content, created_at
'''),
      parameters: {
        'companyId': companyId,
        'customerId': customerId,
        'workerId': workerId,
        'content': content,
      },
    );
    return Interaction.fromRow(result.first.toColumnMap());
  }

  Future<dynamic> findAll(String companyId) async {}
}
