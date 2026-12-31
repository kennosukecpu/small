import 'package:my_backend1/models/task.dart';
import 'package:my_backend1/repositories/task_repository.dart';

class ValidationException implements Exception {
  ValidationException(this.message);
  final String message;
}

class TaskService {
  TaskService(this.repo);
  final TaskRepository repo;

  Future<List<Task>> list(String companyId) async {
    _checkCompanyId(companyId);
    return repo.findAll(companyId);
  }

  Future<Task> register(
    String companyId,
    String workerId,
    String customerId,
    String title,
    DateTime dueDate,
    int progress
  ) async {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      throw ValidationException('名前を入力してください。');
    }
    return repo.create(companyId, workerId, customerId, title, dueDate, progress
    );
  }

  void _checkCompanyId(String companyId) {
    if (companyId.isEmpty) {
      throw ValidationException('会社IDがありません。');
    }
  }
}
