
import 'package:my_backend1/models/report.dart';
import 'package:my_backend1/repositories/report_repository.dart';

class ValidationException implements Exception {
  ValidationException(this.message);
  final String message;
}

class ReportService {
  ReportService(this.repo);
  final ReportRepository repo;

  Future<List<Report>> list(String companyId) {
    return repo.findAll(companyId);
  }

  Future<Report> register(
    String companyId,
    String customerId,
    String workerId,
    String content,
    DateTime createdAt,
  ) async {
    final trimmedContent = content.trim();
    if (trimmedContent.isEmpty) {
      throw ValidationException('名前を入力してください。');
    }

    return repo.create(
      companyId, 
      customerId,
      workerId,
      content, 
      createdAt
      );
  }
}
