import 'package:postgres/postgres.dart';

class ContactRepository {
  ContactRepository(this._conn);

  final Connection _conn;

  Future<List<ContactRepository>> findAll(String companyId) async {
    final result = await _conn.execute(
      Sql.named('SELECT ... FROM customer WHERE ... ORDER BY ...'),
      parameters: {'companyId': companyId},
    );
    return result.map((row) => ContactRepository.fromRow(row.toColumnMap())).toList();
  }

  Future<ContactRepository> create(String companyId, String name, String? email) async{
    final result = await _conn.execute(
      Sql.named('INSERT INTO customer (...) VALUES (...) RETURNING ...')
      parameters: {...},
    );
    return ContactRepository .fromRow(result first toColumnMap());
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

    final repo = ContactRepository(conn);
    
    await conn.close();
  }