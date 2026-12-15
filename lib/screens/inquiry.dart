//　個人事業主用、会社の規模別に
//　料金プランを作ります。
//　カスタムで機能を追加できるようにします。

import 'package:go_router/go_router.dart';

import 'package:small/inquiry/inquiry_controller.dart';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Inquiry extends ConsumerStatefulWidget {
  const Inquiry({super.key});

  @override
  ConsumerState<Inquiry> createState() => _InquiryState();
}

class _InquiryState extends ConsumerState<Inquiry> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _message = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _message.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    await ref
        .read(inquiryControllerProvider.notifier)
        .send(
          name: _name.text.trim(),
          email: _email.text.trim(),
          message: _message.text.trim(),
        );
  }

  void _goTop() {
    ref.read(inquiryControllerProvider.notifier).reset();
    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(inquiryControllerProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('お問い合わせ'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _goTop,
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: state.status == InquiryStatus.sent ? _done() : _form(state),
        ),
        // お問い合わせフォーム
        //　お名前、連絡先メールアドレス、お問い合わせの内容です。
      ),
    );
  }

  Widget _form(InquiryState state) {
    final sending = state.status == InquiryStatus.sending;

    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(24),
        shrinkWrap: true,
        children: [
          TextFormField(
            controller: _name,
            decoration: const InputDecoration(labelText: 'お名前'),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'お名前を入力してください。' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'メールアドレス'),
            validator: (v) {
              if (v == null || v.trim().isEmpty) {
                return 'メールアドレスを入力してください。';
              }
              if (!v.contains('@')) return 'メールアドレスの形式が正しくありません。';
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _message,
            maxLines: 6,
            decoration: const InputDecoration(
              labelText: 'お問い合わせ内容',
              alignLabelWithHint: true,
            ),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? '内容を入力してください。' : null,
          ),
          const SizedBox(height: 16),
          if (state.error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(
                state.error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          FilledButton(
            onPressed: sending ? null : _submit,
            child: sending
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('送信する'),
          ),
        ],
      ),
    );
  }

  Widget _done() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle, size: 48),
          const SizedBox(height: 16),
          const Text('送信しました。お問い合わせありがとうございます。'),
          const SizedBox(height: 24),
          TextButton(onPressed: _goTop, child: const Text('トップページへ戻る')),
        ],
      ),
    );
  }
}
