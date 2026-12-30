import 'dart:io';

import 'package:dart_frog/dart_frog.dart';
import 'package:my_backend1/services/customer_service.dart';
import 'package:my_backend1/services/validation_exception.dart';

Future<Response> onRequest(RequestContext context) async {
  switch (context.request.method) {
    case HttpMethod.get:
      return _list(context);
    case HttpMethod.post:
      return _create(context);
    default:
      return Response(statusCode: HttpStatus.methodNotAllowed);
  }
}

Future<Response> _list(RequestContext context) async {
  final service = context.read<CustomerService>();
  final companyId = context.read<String>();

  final customers = await service.list(companyId);

  return Response.json(
    body: customers.map((c) => c.toJson()).toList(),
  );
}

Future<Response> _create(RequestContext context) async {
  final service = context.read<CustomerService>();
  final companyId = context.read<String>();

  final body = await context.request.json() as Map<String, dynamic>;
  final name = body['name'] as String? ?? '';
  final email = body['email'] as String?;

  try {
    final customer = await service.register(companyId, name, email);
    return Response.json(statusCode: 201, body: customer.toJson());
  } on ValidationException catch (e) {
    return Response.json(statusCode: 400, body: {'error': e.message});
  }
}
