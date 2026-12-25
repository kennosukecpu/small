import 'dart:io';
import 'package:my_backend1/repositories/orders_repository.dart';

class ValidationException implements Exception {
  ValidationException(this.message);
  final String message;
}

class OrdersService {
  OrdersService(this.repo);

  final ProductRepository repo;

  Future<dynamic> list(String companyId) async {
    return repo.findAll(companyId);
  }

  Future<dynamic> register(String companyId, String name) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ValidationException('名前を入力してください。');
    }
  }
}
