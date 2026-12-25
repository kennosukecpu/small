import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../inquiry/inquiry_repository.dart';

enum InquiryStatus { idle, sending, sent, error }

class InquiryState {
  const InquiryState({this.status = InquiryStatus.idle, this.error});

  final InquiryStatus status;
  final String? error;
}

class InquiryController extends Notifier<InquiryState> {
  @override
  InquiryState build() => const InquiryState();

  Future<void> send({
    required String name,
    required String email,
    required String message,
  }) async {
    state = const InquiryState(status: InquiryStatus.sending);
    try {
      await ref
          .read(inquiryRepositoryProvider)
          .send(name: name, email: email, message: message);
      state = const InquiryState(status: InquiryStatus.sent);
    } catch (_) {
      state = const InquiryState(
        status: InquiryStatus.error,
        error: '送信に失敗しました。時間をおいて、もう一度お試しください。',
      );
    }
  }

  void reset() => state = const InquiryState();
}

final inquiryControllerProvider =
    NotifierProvider<InquiryController, InquiryState>(InquiryController.new);
