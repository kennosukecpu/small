import 'package:material_ui/material_ui.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

_MyHomePageState extends State<MyHomePage> {

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar:AppBar(title: const Text('入力フォーム')),
    body: Column(children: [
    Expanded(child: 
    ListView.builder(itemCount: texts.length,itemBuilder: (context, index){
    final List<String> texts = [];
      final text = texts[index]; 
      return ListTile(title:Text(text),);
    },)),  
    ],)
    );
}}