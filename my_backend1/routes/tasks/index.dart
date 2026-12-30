import 'dart:io';
import 'package:dart_frog/dart_frog.dart';
import 'package:my_backend1/repositories/product_repository.dart';
import 'package:my_backend1/repositories/tasks_repository.dart';
import 'package:my_backend1/company_id.dart';

class TasksController {
  TasksController(this._repository);

  final ProductRepository _repository;

  static final _uuid = RegExp(
    r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
    caseSensitive: false,
  );
  Response _error(int status, String message) {
    return Response.json(statusCode: status, body: {'error': message});
  }

  Future<Response> show(RequestContext context, String id) async {
    if (!_uuid.hasMatch(id)) {
      return _error(HttpStatus.badRequest, 'idの形式が不正です。');
    }
    final companyId = context.read<companyId>().value;
    final tasks = await _repository.findById(companyId, id);

    if (tasks == null) {
      return _error(HttpStatus.notFound, '商品が見つかりません。');
    }
    return Response.json(body: tasks);
  }
}
