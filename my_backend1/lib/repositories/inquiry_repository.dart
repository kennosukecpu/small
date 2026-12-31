import 'package:my_backend1/models/inquiry.dart';
import 'package:postgres/postgres.dart';

class InquiryRepository {
  InquiryRepository(this.connection);
  final Connection connection;

  Future<List<Inquiry>> findAll(String companyId) async {
    final result = await connection.execute(
      Sql.named('''
      select id, company_id, name, email, content, status, created_at
      from inquiry
      where company_id = @companyId
      order by created_at DESC
'''),
      parameters: {'companyId': companyId},
    );
    return result.map((row) => Inquiry.fromRow(row.toColumnMap())).toList();
  }

  Future<Inquiry> create(String companyId, String name, String? email, 
  String content, String s, String status, String createdAt ) async {
    final result = await connection.execute(
      Sql.named('''
     insert into inquiry (id, company_id, name, email, content, status, created_at
     VALUES (@companyId, @name, @email, @content, @status, @created_at)
     RETURNING id, company_id, name, email, content, status, created_at
      )
   
'''),
      parameters: {'companyId': companyId, 'name': name, 'email': email,},
    );
    return Inquiry.fromRow(result.first.toColumnMap());
  }
}
