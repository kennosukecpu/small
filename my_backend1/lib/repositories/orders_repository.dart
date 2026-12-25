import 'package:my_backend1/models/orders.dart';
import 'package:postgres/postgres.dart';

class OrdersRepository {
  OrdersRepository(this.connection);
  final Connection connection;

  Future<List<Orders>> findAll(String companyId) async {
    final result = await connection.execute(
      Sql.named('''
        select id, company_id,customer_id,product_id,quantity,status, ordered_at, created_at
        from orders
        where company_id = @companyId
        order by ordered_at desc
'''),
      parameters: {'companyId': companyId},
    );
    return result.map((row) => Orders.fromRow(row.toColumnMap())).toList();
  }

  Future<Orders> create(
    String companyId,
    String customerId,
    String productId,
    int quantity,
    String status,
    DateTime orderedAt,
  ) async {
    final result = await connection.execute(
      Sql.named('''
      insert into orders ()
      values (@companyId, @customerId, @productId, @quantity, @status, @orderedAt)
      returning id, company_id, customer_id, product_id, quantity, status, ordered_at, created_at
'''),
      parameters: {
        'companyId': companyId,
        'customerId': customerId,
        'productId': productId,
        'quantity': quantity,
        'status': status,
        'orderedAt': orderedAt,
      },
    );
    return Orders.fromRow(result.first.toColumnMap());
  }
}
