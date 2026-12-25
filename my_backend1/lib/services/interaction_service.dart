import 'dart:io';

import 'package:my_backend1/repositories/interaction_repository.dart';
import 'package:my_backend1/services/customer_service.dart';

class InteractionService implements Exception {
  ValidationException(this.message);
  final String message;
}

class InteractionService {
  InteractionService(this.repo);
  final InteractionRepository repo;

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
