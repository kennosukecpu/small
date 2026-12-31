import 'dart:io';
import 'package:dart_frog/dart_frog.dart';
import 'package:my_backend1/repositories/customer_repository.dart';
import 'package:my_backend1/services/customer_service.dart';
import 'package:my_backend1/company_id.dart';
import 'package:postgres/postgres.dart';

Connection? _connection;

Future<Connection> _getConnection() async {
  return _connection ??= await Connection.open(
    Endpoint(host: '', database: '', username: '', password: ''),
    settings: const ConnectionSettings(sslMode: SslMode.disable),
  );
}

Handler middleware(Handler handler) {
  return (context) async {
    final companyId = context.request.headers['x-company-id'];
    if (companyId == null || companyId.isEmpty) {
      return Response(statusCode: 401, body: '');
    }

    final connection = await _getConnection();
    final service = CustomerService(CustomerRepository(connection));

    return handler(
      context
          .provide<CustomerService>(() => service)
          .provide<String>(() => companyId),
    );
  };
}
