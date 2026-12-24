import 'package:postgres/postgres.dart';

import '../lib/repositories/customer_repository.dart';

Future<void> main() async {
  final connection = await Connection.open(
    Endpoint(host: '', database: '', username: '', password: ''),
    settings: ConnectionSettings(sslMode: SslMode.disable),  
  );

  final companyResult = await connection.execute(
    Sql.named('insert into company (name) values ('テスト会社') returning id'),
  );
  final companyId = companyResult.first.first.toString();
  print('会社 id: $companyId');
   
  final repo = CustomerRepository(connection);

  final c1 = await repo.create(companyId, '山田太郎', 'xXXXXX@XXXXX');
  final c2 = await repo.create(companyId, '鈴木花子', null);
  print('登録: ${c1.toJson()}');
  print('登録: ${c2.toJson()}');

  final list = await repo.findAll(companyId);
  print('件数: ${list.length}');
  for(final c in list){
    print('${c.name} / ${c.email}');
  }

  await connection.close();
}
