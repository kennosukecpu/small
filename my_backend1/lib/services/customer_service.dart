import 'package:my_backend1/models/customer.dart';
import 'package:my_backend1/repositories/customer_repository.dart';

///　入力が正しくないときにエラーを出す。
class ValidationException implements Exception {
  ValidationException(this.message);
  final String message;
}

class CustomerService {
  CustomerService(this.repo);
  final CustomerRepository repo;

  Future<List<Customer>> list(String companyId) {
    return repo.findAll(companyId);
  }

  /// 入力を確認と整えてから、顧客を一件登録する。
  Future<Customer> register(
    String companyId,
    String name,
    String? email,
  ) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ValidationException('名前を入力してください。');
    }
    final trimmedEmail = email?.trim();
    final cleanedEmail = (trimmedEmail == null || trimmedEmail.isEmpty)
        ? null
        : trimmedEmail;

    if (cleanedEmail != null && !cleanedEmail.contains('@')) {
      throw ValidationException('@を入力してください。');
    }
    return repo.create(companyId, trimmedName, cleanedEmail);
  }
}
