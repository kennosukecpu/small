import 'package:my_backend1/models/customer.dart';
import 'package:postgres/postgres.dart';

class CustomerRepository {
  CustomerRepository(this.connection);
  final Connection connection;

  Future<List<Customer>> findAll(String companyId) async {
    final result = await connection.execute(
      Sql.named('''
       select id, company_id, name, email, created_at
       from customer
       where company_id = @companyId
       order by created_at DESC
       '''),
      parameters: {'companyId': companyId},
    );
    return result.map((row) => Customer.fromRow(row.toColumnMap())).toList();
  }

  Future<Customer> create(String companyId, String name, String? email) async {
    final result = await connection.execute(
      Sql.named('''
   INSERT INTO customer (company_id, name, email)
   VALUES (@companyId, @name, @email)
   RETURNING id,company_id, name, email, created_at
'''),
      parameters: {'companyId': companyId, 'name': name, 'email': email},
    );
    return Customer.fromRow(result.first.toColumnMap());
  }
}
