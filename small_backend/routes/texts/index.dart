import 'dart:io';

import 'package:dart_frog/dart_frog.dart';

final _texts = <String>[];

Future<Response> onRequest(RequestContext context) async {
  switch (context.request.method) {
    case HttpMethod.get:
      return Response.json(body: {'texts': _texts});
    case HttpMethod.post:
      final json = await context.request.json() as Map<String, dynamic>;
      final body = (json['body'] as String?)?.trim() ?? '';
      if (body.isEmpty) {
        return Response.json(
          statusCode: HttpStatus.badRequest,
          body: {'error': 'body is required'},
        );
      }
      _texts.add(body);
      return Response.json(
        statusCode: HttpStatus.created,
        body: {'body': body},
      );

    default:
      return Response(statusCode: HttpStatus.methodNotAllowed);
  }
}
