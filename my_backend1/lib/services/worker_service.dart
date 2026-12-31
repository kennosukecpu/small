import 'package:my_backend1/models/worker.dart';
import 'package:my_backend1/repositories/worker_repository.dart';

class ValidationException implements Exception {
  ValidationException(this.message);
  final String message;
}

class WorkerService {
  WorkerService(this.repo);
  final WorkerRepository repo;

  Future<dynamic> list(String companyId) async {
    return repo.findAll(companyId);
  }

  Future<Worker> register(String companyId, String name, String email) async {
    final trimmedName = name.trim();
    final trimmedEmail = email.trim();
    if (trimmedName.isEmpty) {
      throw ValidationException('名前を入力してください。');
    }

    return repo.create(companyId, trimmedName, trimmedEmail);
  }
}
