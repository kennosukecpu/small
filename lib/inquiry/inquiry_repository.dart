
import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract class InquiryRepository {
  Future<void> send({
    required String name,
    required String email,
    required String message,
  });
}

//　後で、サーバーのAPIを呼ぶクラスに差し替える。
class FakeInquiryRepository implements InquiryRepository {
  @override
  Future<void> send({
    required String name,
    required String email,
    required String message,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
  }
}

final inquiryRepositoryProvider = Provider<InquiryRepository>(
  (ref) => FakeInquiryRepository(),
);
