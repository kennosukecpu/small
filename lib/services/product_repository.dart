import '../models/product.dart';
import '../repositories/product_repository.dart';

class ValidationException implements Exception {
  ValidationException(this.message);
  final String message;
}

class ProductServices {
  ProductService(this.repo);

  Future<List<Product>> List(String companyId) {
    return repo.findAll(companyId);
  }

  Future<Product> register(String companyId, String name) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ValidationException('名前を入力してください。');
    }

    return repo.create(name);
  }
}
