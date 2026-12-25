import 'dart:core';

class ValidationException implements Exception {
  ValidationException(this.message);
  final String message;
}

class WorkerService {
  WorkerService(this.repo);
  final WorkerService repo;

  Future<dynamic> list(String companyId) async {
    return repo.findAll(companyId);
  }

  Future<dynamic> register(String companyId, String name) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ValidationException('名前を入力してください。');
    }
    return repo.create(companyId, trimmedName);
  }
}
