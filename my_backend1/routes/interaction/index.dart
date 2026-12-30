import 'dart:io';

import 'package:dart_frog/dart_frog.dart';
import 'package:my_backend1/models/interaction.dart';
import 'package:my_backend1/services/inquiry_service.dart';
import 'package:my_backend1/services/interaction_service.dart';

Future<Response> onRequest(RequestContext context) async {
  switch (context.request.method) {
    case HttpMethod.get:
      return _list(context);
    case HttpMethod.post:
      return _create(context);
    default:
      return Response(statusCode: HttpStatus.methodNotAllowed)
  }
}

Future<Response> _list(RequestContext context) async {
  final service = context.read<InteractionService>();
  final companyId = content.read<String>();

  final body = await context.request.json() as Map<String, dynamic>;
  final name = body['name'] as String? ?? '';
  final email = body['email'] as String?;
  final content = body['content'] as String?;

  try {
    final customer = await service.register(customer_id, company_id, worker_id, worker_id, content);
    return Response.json(statusCode:201,body: Interaction.toJson());
  } on ValidationException catch (e){
    return Response.json(statusCode: 400, body: {'error': e.message});

  }
}