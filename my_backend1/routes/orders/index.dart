
import 'package:dart_frog/dart_frog.dart';
import 'package:my_backend1/repositories/orders_repository.dart';
import 'dart:io';
import 'package:my_backend1/company_id.dart';


class OrderController {
  OrderController(this._repository);

  final OrderRepository _repository;
  
  static final _uuid = RegExp(
   r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
   caseSensitive: false,);

  Response _error(int status, String message) {
    return Response.json(statusCode: status, body: {'error': message});
  }
  
  Future<Response> show(RequestContext context, String id) async {
    if(!_uuid.hasMatch(id)){
      return _error(HttpStatus.badRequest, 'idの形式が不正です。');
    }
    final companyId = context.read<CompanyId>().value;
    final order = await _repository.findById(companyId, id);

    if (order == null){
    return _error(HttpStatus.notFound, '注文が見つかりません。');
    }

    return Response.json(body:order);
  }}
