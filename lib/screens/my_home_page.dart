import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:small/providers/texts_provider.dart';



class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key});

  @override
  ConsumerState<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends ConsumerState<MyHomePage> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final texts = ref.watch(textsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('テキスト')),
      body: Padding(padding:const EdgeInsets.all(16),
        child: 
          
          TextField(
            controller: _controller,
            decoration: const InputDecoration(labelText: '入力してください。'),
            onSubmitted: (value) async {
              if (value.trim().isEmpty) return;
              await ref.read(textsProvider.notifier).add(value);
              _controller.clear();
            },
          ),
          
          Expanded(
            child: texts.when(
              data: (list) => ListView.builder(
              itemCount: list.length,
              itemBuilder: (_ , i) => ListTile(title: Text(list[i])),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Text('エラー: $e'),
              
            ),
          ),
  