import 'dart:core';
import 'package:my_backend1/models/inquiry.dart';
import 'package:my_backend1/repositories/inquiry_repository.dart';

class ValidationException implements Exception {
  ValidationException(this.message);
  final String message;
}

class InquiryService {
  InquiryService(this.repo);
  final InquiryRepository repo;

  Future<List<Inquiry>> list(String companyId) {
    return repo.findAll(companyId);
  }

  Future<Inquiry> register(
    String companyId,
    String customerId,
    String name,
    String? email,
    String content,
    String status,
    String createdAt,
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
    name.trim();
    if (trimmedName.isEmpty) {
      throw ValidationException('内容を入力してください。');
    }
    return repo.create(
      companyId,
      customerId,
      name,
      email!,
      content,
      status,
      createdAt,
    );
  }
}
