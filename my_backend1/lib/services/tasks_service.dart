import 'package:my_backend1/models/tasks.dart';
import 'package:my_backend1/repositories/tasks.dart';

class ValidationException implements Exception {
  ValidationException(this.message);
  final String message;
}

class TasksService {
  TasksService(this.repo);
  final TasksService repo;

  Future<List<TasksService>> list(String companyId) {
    return repo.findAll(companyId);
  }

  Future<TasksService> register(
    String companyId,
    String name,
    String email,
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
