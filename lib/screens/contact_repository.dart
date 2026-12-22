import 'package:postgres/postgres.dart';

class ContactRepository {
  CustomerRepository(this._conn);

  final Connection _conn;

  Future<List<Customer>> findAll(String companyId) async {
    final result = await _conn.execute(
      Sql.named('SELECT ... FROM customer WHERE ... ORDER BY ...'),
      parameters: {'companyId': companyId},
    );
    return result.map((row) => Customer.fromRow(row.toColumnMap())).toList();
  }

  Future<Customer> create(String companyId, String name, String? email) async{
    final result = await _conn.execute(
      Sql.named('INSERT INTO customer (...) VALUES (...) RETURNING ...')
      parameters: {...},
    );
    return Customer fromRow(result first toColumnMap());
  }}

  Future<void> main() async {
    final conn = await Connection.open(
      Endpoint(
        host: 'localhost',
        database: 'postgres',
        username: 'kennosuke',
        password: 'ken1997516',
      ),
      settings: ConnectionSettings(sslMode: SslMode.disable),
    );

    final repo = CustomerRepository(conn);
    
    await conn.close();
  }