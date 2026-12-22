import 'package:postgres/postgres.dart';

class CustomerSupportRepository {
  CustomerSupportRepository(this._conn);

  final Connection _conn;

  Future<List<Customer>> findAll(String )
}
