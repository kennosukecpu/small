import 'dart:io';
import 'package:dart_frog/dart_frog.dart';
import 'package:my_backend1/services/company_service.dart';

Future<Response> onRequest(RequestContext context, String id) async {
  return switch (context.request.method) {
    HttpMethod.get => _show(context, id),
    _ => Response(statusCode: HttpStatus.methodNotAllowed),
  };
}

Future<Response> onRequest(RequestContext context, String id) async {
  return switch (context.request.method) {
    HttpMethod.get => _show(context, id),
    _ => Response(statusCode: HttpStatus.methodNotAllowed),
  };
}

Future<Response> _show(RequestContext context, String id) async {
  final companyId = context.read<CompanyId>().value;
  if (id != companyId) return _notFound();

  return Response.json(body: company.toJson());
}

Response _notFound() => Response.json(
  statusCode: HttpStatus.notFound,
  body: {'error': '会社が見つかりません。'},
);
