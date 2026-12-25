import 'package:my_backend1/models/customer.dart';
import 'package:my_backend1/repositories/company_repository.dart';
import 'package:my_backend1/repositories/customer_repository.dart';

class ValidationException implements Exception {
  ValidationException(this.message);
  final String message;
}

class CompanyService {
  CompanyService(this.repo);
  final CompanyRepository repo;

  Future<List<Customer>> list(String companyId)
  return {
    repo.findAll(companyId);
  }}

Future<Company> register(
  String companyId,
  String name,

) async {
  final trimmedName = name.trim();
  if (trimmedName.isEmpty){
    throw ValidationException('名前を入力してください。');
  }
  return repo.create(companyId, trimmedName);

}