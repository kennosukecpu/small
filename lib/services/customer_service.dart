import '../models/customer.dart';
import '../repositories/customer_repository.dart';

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
  final String? cleanedEmail = (trimmedEmail == null || trimmedEmail.isEmpty)
      ? null : trimmedEmail;

  if(cleanedEmail != null && !cleanedEmail.contains('@')){
    throw ValidationException('@を入力してください。');
  }  
    return repo.create(companyId, trimmedName, cleanedEmail);
  }
}
