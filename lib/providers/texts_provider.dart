import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api.dart';

class TextsNotifier extends AsyncNotifier<List<String>> {
  @override
  Future<List<String>> build() => fetchTexts();

  Future<void> add(String body) async {
    await addText(body);
    state = const AsyncLoading();
    state = await AsyncValue.guard(fetchTexts);
  }
}

final textsProvider = AsyncNotifierProvider<TextsNotifier, List<String>>(
  TextsNotifier.new,
);
