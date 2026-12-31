import 'dart:core';
import 'package:my_backend1/models/product.dart';
import 'package:my_backend1/repositories/product_repository.dart';

class ValidationException implements Exception {
  ValidationException(this.message);
  final String message;
}

class ProductService {
  ProductService(this.repo);

  final ProductRepository repo;

  Future<dynamic> list(String companyId) async {
    return repo.findAll(companyId);
  }

  Future<Product> register(String companyId, String name) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ValidationException('名前を入力してください。');
    }
    return repo.create(companyId,trimmedName);
  }
}
