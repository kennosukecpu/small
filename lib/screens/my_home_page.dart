import 'package:material_ui/material_ui.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<String> texts = [];
  final TextEditingController _controller = TextEditingController();
  
  @override
  void dispose(){
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('入力フォーム')),
      body: Column(
        children: [
          TextField(
            onSubmitted: (value) {
              setState(() {
                texts.add(value);
              });
              _controller.clear();
            },
          ),
          Expanded(
            child: ListView.builder(
              itemCount: texts.length,
              itemBuilder: (context, index) {
                final text = texts[index];
                return ListTile(title: Text(text));
              },
            ),
          ),
        ],
      ),
    );
  }
}
