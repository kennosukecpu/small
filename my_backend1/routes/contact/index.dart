import 'package:dart_frog/dart_frog.dart';

Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.post) {
    return Response(statusCode: 405);
  }
  final body = await context.request.json() as Map<String, dynamic>;
  final name = (body['name'] as String? ?? '').trim();

  if (name.isEmpty) {
    return Response.json(
      statusCode: 400,
      body: {
        'errors': {'name': '名前を入力してください。'},
      },
    );
  }
  Object? contactLogic;
  return Response.json(
    statusCode: 201,
    body: contactLogic,
  );
}
