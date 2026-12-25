import 'package:my_backend1/models/product.dart';
import 'package:postgres/postgres.dart';

class ProductRepository {
  ProductRepository(this.connection);
  final Connection connection;

  Future<List<Product>> findAll(String companyId) async {
    final result = await connection.execute(
      Sql.named('''
select id, company_id, name, created_at
from product
where company_id = @companyId
order by created_at DESC 
'''),
      parameters: {'companyId': companyId},
    );
    return result.map((row) => Product.fromRow(row.toColumnMap())).toList();
  }

  Future<Product> create(String companyId, String name) async {
    final result = await connection.execute(
      Sql.named('''
     INSERT INTO product(company_id,name)
     VALUES (@companyId, @name)
     RETURNING id, company_id, name,created_at
'''),
      parameters: {'companyId': companyId, 'name': name},
    );
    return Product.fromRow(result.first.toColumnMap());
  }
}
